From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Tue, 27 Apr 2021 06:45:34 +0000
Message-ID: <119719.rc620911566@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc615796391@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc615796391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r620911566
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -0,0 +1,272 @@
> [...]
> +          -P /run/seafile/server.pid \
> +          -p /run/seafile
> +        '';
> +        PIDFile = "/run/seafile/server.pid";
> +      };
> +      preStart = ''
> +        mkdir -p ${seafRoot}/{conf,data}
> +        mkdir -p ${dataDir}/library-template

The error log looks like this:
```
server # [    5.433436] systemd[819]: seaf-server.service: Failed to set up special execution directory in /var/lib: File exists
server # [    5.437448] systemd[819]: seaf-server.service: Failed at step STATE_DIRECTORY spawning /nix/store/sl94ch8cwa5f1awlkincp3shjhvpma1z-unit-script-seaf-server-pre-start/bin/seaf-server-pre-start: File exists
server # [    5.442685] systemd[1]: seaf-server.service: Control process exited, code=exited, status=238/STATE_DIRECTORY
```

The [documentation]() states:
> If set, when the unit is started, one or more directories by the specified names will be created (including their parents) below the locations defined in the following table.

But it's unclear to me whether this apply to ExecStartPre as well? I suspected that the preScript was messing with directory structure, but the error is still present after removing it.

**edit**: after some more tests:
- it seems that systemd complains about existing dir if we have such a directive: `StateDirectory = [ "seafile" "seafile/data" ];`. I suppose it's designed to provide independent directories, not a hierarchy of folders.
- even if `StateDirectory = [ "seafile/data" ];` creates the upper `/var/lib/seafile` directory it's probably handled in a different way (cleaned between uses?) and the app fails to start because of missing database (which was created in preStart).

So for now, I don't see any way forward with this. Conceptually I'd say systemd provides a writable directory in an app-agnostic way and it's up to the application to creates its own hierarchy. I'm fine with that. Are those `mkdir` bothering you?
