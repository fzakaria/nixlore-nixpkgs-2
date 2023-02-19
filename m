From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sftpgo: init, nixos/tests/sftpgo: init
Date: Sun, 19 Feb 2023 03:10:47 +0000
Message-ID: <184586.rc1111141623@nixpkgs.nixlore.dev>
In-Reply-To: <184586.rc1111141444@nixpkgs.nixlore.dev>
References: <184586@nixpkgs.nixlore.dev> <184586.rc1111141444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184586#discussion_r1111141623
X-GitHub-Login: yu-re-ka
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

`StateDirectory` only works if it is inside `/var/lib`.

maybe do `createHome`  only if the dataDir is _not_ `/var/lib/sftpgo`?

Some might argue that the dataDir should not be configurable in the first place, and it is the user's task to somehow bind-mound or symlink the data to /var/lib.
