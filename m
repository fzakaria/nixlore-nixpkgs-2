From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrd: init at 1.0.4
Date: Thu, 23 Dec 2021 13:09:59 +0000
Message-ID: <146795.rc774560408@nixpkgs.nixlore.dev>
In-Reply-To: <146795.patch.e16074e889c8@nixpkgs.nixlore.dev>
References: <146795@nixpkgs.nixlore.dev> <146795.patch.e16074e889c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146795#discussion_r774560408
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tetrd.nix b/nixos/modules/services/networking/tetrd.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +      serviceConfig = {
> +        ExecStart = "${pkgs.tetrd}/opt/Tetrd/bin/tetrd";
> +        Restart = "always";
> +        RuntimeDirectory = "tetrd";
> +        RootDirectory = "/run/tetrd";
> +        DynamicUser = true;
> +        PermissionsStartOnly = true;

This is deprecated. You should move your `preStart` script into a file (`pkgs.writeShellScriptBin` or whatever) and then call that script via `ExecStartPre=+/nix/store/xxxxxxx-myscript.sh` if that is what is required. `systemd.tmpfiles.rules` might be a better alternative, though.
