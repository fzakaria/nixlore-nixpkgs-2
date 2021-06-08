From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/synergy: add encryption support to server
Date: Tue, 08 Jun 2021 10:27:34 +0000
Message-ID: <125002.rc647314652@nixpkgs.nixlore.dev>
In-Reply-To: <125002.rc643085614@nixpkgs.nixlore.dev>
References: <125002@nixpkgs.nixlore.dev> <125002.rc643085614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125002#discussion_r647314652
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

Thanks for the feedback. I used this path because it is the default used by Synergy if you don't pass an option...

But that made me realize that this would result in inconsistent behavior. If you don't specify anything, a cert from a mutable location is used. If you _do_ specify a path (could even be the same one), that cert will get copied to the store and used from there.

So, I'm guessing it would be better to change this data type to a string. What do you think?

And if I change it, should I still change the example path?
