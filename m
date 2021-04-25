From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mosquitto: harden systemd unit and fix deprecation warnings
Date: Sun, 25 Apr 2021 13:16:07 +0000
Message-ID: <120536.rc619814646@nixpkgs.nixlore.dev>
In-Reply-To: <120536.patch.a2d1d16af82b@nixpkgs.nixlore.dev>
References: <120536@nixpkgs.nixlore.dev> <120536.patch.a2d1d16af82b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120536#discussion_r619814646
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mosquitto.nix b/nixos/modules/services/networking/mosquitto.nix
> @@ -233,15 +233,50 @@ in
> [...]
>          ProtectKernelTunables = true;
> -        NoNewPrivileges = true;
> +        ProtectProc = "invisible";
> +        ProcSubset = "pid";
> +        ProtectSystem = "strict";
> +        ReadWritePaths = [
> +          cfg.dataDir
> +          "/tmp"  # mosquitto_passwd creates files in /tmp before moving them

Without this we get the following error. Adding `/tmp` here is a non-issue, because it is a `PrivateTmp` anyway.

```
server # [   11.458054] systemd[1]: mosquitto.service: Control process exited, code=exited, status=1/FAILURE
server # [   11.460356] mosquitto-pre-start[865]: + /nix/store/61qqw8pvlbik2vzrh1p4gmlcvmi0a6p2-mosquitto-2.0.10/bin/mosquitto_passwd -b /var/lib/mosquitto/passwd mqtt VERY_secret
server # [   11.463963] systemd[1]: mosquitto.service: Failed with result 'exit-code'.
server # [   11.466167] mosquitto-pre-start[870]: Error: Unable to open temporary file. Read-only file system.
```
