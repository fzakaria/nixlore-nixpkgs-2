From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/synergy: add encryption support to server
Date: Fri, 11 Jun 2021 10:19:16 +0000
Message-ID: <125002.rc649864650@nixpkgs.nixlore.dev>
In-Reply-To: <125002.rc643085614@nixpkgs.nixlore.dev>
References: <125002@nixpkgs.nixlore.dev> <125002.rc643085614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125002#discussion_r649864650
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/synergy.nix b/nixos/modules/services/misc/synergy.nix
> @@ -70,6 +70,26 @@ in
> [...]
> +              a valid product key.
> +            '';
> +          };
> +
> +          cert = mkOption {
> +            type = types.nullOr types.path;
> +            default = null;
> +            example = ~/.synergy/SSL/Synergy.pem;

Those are some good points.

Taking all the feedback into consideration, I think it's probably best to turn this into a string and leave the example path as is, since that is the actual default when the option is not provided. This way it's possible to provide a global cert for all users by specifying an absolute path, if desired, or alternatively use per-user certs relative to the home directory (which makes most sense when I think about it).

Btw, I didn't find a home-manager module for synergy.
