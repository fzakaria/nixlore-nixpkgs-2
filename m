From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sftpgo: init, nixos/tests/sftpgo: init
Date: Sun, 19 Feb 2023 03:21:55 +0000
Message-ID: <184586.rc1111142410@nixpkgs.nixlore.dev>
In-Reply-To: <184586.rc1111141444@nixpkgs.nixlore.dev>
References: <184586@nixpkgs.nixlore.dev> <184586.rc1111141444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184586#discussion_r1111142410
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

> `StateDirectory` only works if it is inside `/var/lib`.

Indeed. A good pattern in NixOS is to leave the user with an escape hatch that we don't provision directories for them. When dealing with network filesystems, etc... this can cause users problems. See an example of what is a good way to handle state directory creation here: https://github.com/NixOS/nixpkgs/blob/de5448dab588ad41aef40f8c7c0c230981656698/nixos/modules/services/security/cfssl.nix#L11


> maybe do `createHome` only if the dataDir is _not_ `/var/lib/sftpgo`?

Never use `createHome` to create state directories because it ends poorly for some users needs (see prior comment about network mounts).

> Some might argue that the dataDir should not be configurable in the first place, and it is the user's task to somehow bind-mound or symlink the data to /var/lib.

This certainly would make life easier for developers... though at the cost of the end user. Conditionally creating the directory as in the example I linked above is the best compromise on my opinion.
