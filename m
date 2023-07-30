From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats: Add libconfig format generator
Date: Sun, 30 Jul 2023 19:49:22 +0000
Message-ID: <246115.rc1278609079@nixpkgs.nixlore.dev>
In-Reply-To: <246115.rc1278589888@nixpkgs.nixlore.dev>
References: <246115@nixpkgs.nixlore.dev> <246115.rc1278589888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246115#discussion_r1278609079
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/libconfig/default.nix b/pkgs/pkgs-lib/formats/libconfig/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +        valueType = (oneOf [
> +          bool
> +          int
> +          float
> +          str
> +          path
> +          (attrsOf valueType)
> +          (listOf valueType)

> `.lib`

Sounds good.

> most similar to a nix list

Seems reasonable, although if applications require arrays instead of lists, such a default may be counterproductive.
I don't think either of us knows what the default list type should be, so perhaps best to add a default later then.
