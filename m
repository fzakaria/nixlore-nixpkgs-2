From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mautrix-signal: init at 0.1.1
Date: Tue, 13 Apr 2021 11:25:01 +0000
Message-ID: <119285.rc612358688@nixpkgs.nixlore.dev>
In-Reply-To: <119285.patch.a71b18f5d48e@nixpkgs.nixlore.dev>
References: <119285@nixpkgs.nixlore.dev> <119285.patch.a71b18f5d48e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119285#discussion_r612358688
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mautrix-signal/default.nix b/pkgs/servers/mautrix-signal/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    exec python -m mautrix_signal "$@"
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $out/bin
> +
> +    # Make a little wrapper for running mautrix-signal with its dependencies
> +    echo "$mautrixSignalScript" > $out/bin/mautrix-signal

```suggestion
    echo "#!/bin/sh
      exec python -m mautrix_signal \"$@\"
    " > $out/bin/mautrix-signal
```
