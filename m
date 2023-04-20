From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sftpgo: init, nixos/tests/sftpgo: init
Date: Thu, 20 Apr 2023 12:31:34 +0000
Message-ID: <184586.rc1172519116@nixpkgs.nixlore.dev>
In-Reply-To: <184586.rc1111141444@nixpkgs.nixlore.dev>
References: <184586@nixpkgs.nixlore.dev> <184586.rc1111141444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184586#discussion_r1172519116
X-GitHub-Login: yayayayaka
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

> You use 3 different methods to create this directory: `StateDirectory`, `tmpfiles`, and `createHome`.

I was trying my best :laughing: 

> You should not use `createHome`. In my opinion you should use `StateDirectory`.

Thanks, I updated the module with your example in mind. Does it look better now?
