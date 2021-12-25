From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrd: init at 1.0.4
Date: Sat, 25 Dec 2021 01:15:20 +0000
Message-ID: <146795.rc775094929@nixpkgs.nixlore.dev>
In-Reply-To: <146795.rc774560408@nixpkgs.nixlore.dev>
References: <146795@nixpkgs.nixlore.dev> <146795.rc774560408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146795#discussion_r775094929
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

Sorry, my mistake on `systemd.tmpfiles.rules`! If you have any questions about running `ExecStartPre` scripts as the `root` user please let me know and I can provide an example. Great work!
