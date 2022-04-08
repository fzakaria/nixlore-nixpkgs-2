From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dendrite: add an option loadCredential
Date: Fri, 08 Apr 2022 07:42:58 +0000
Message-ID: <164135.rc845831801@nixpkgs.nixlore.dev>
In-Reply-To: <164135.rc845665891@nixpkgs.nixlore.dev>
References: <164135@nixpkgs.nixlore.dev> <164135.rc845665891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164135#discussion_r845831801
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/dendrite.nix b/nixos/modules/services/misc/dendrite.nix
> @@ -89,7 +103,7 @@ in
>            };
>            private_key = lib.mkOption {
>              type = lib.types.path;
> -            example = "${workingDir}/matrix_key.pem";
> +            example = "/$CREDENTIALS_DIRECTORY/private_key";

Yes, it's ugly. However, to pass the type check of `lib.types.path`, the prefix `/` is needed.
