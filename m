From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sftpgo: init, nixos/tests/sftpgo: init
Date: Sun, 19 Feb 2023 03:09:04 +0000
Message-ID: <184586.rc1111141444@nixpkgs.nixlore.dev>
In-Reply-To: <184586.patch.a11c9cf7dc74@nixpkgs.nixlore.dev>
References: <184586@nixpkgs.nixlore.dev> <184586.patch.a11c9cf7dc74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184586#discussion_r1111141444
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sftpgo.nix b/nixos/modules/services/web-apps/sftpgo.nix
> @@ -0,0 +1,377 @@
> [...]
> +      default = [];
> +      description = mdDoc ''
> +        Additional command line arguments to pass to the sftpgo daemon.
> +      '';
> +      example = [ "--log-level" "info" ];
> +    };
> +
> +    dataDir = mkOption {

You use 3 different methods to create this directory: `StateDirectory`, `tmpfiles`, and `createHome`.

You should not use `createHome`. In my opinion you should use `StateDirectory`.
