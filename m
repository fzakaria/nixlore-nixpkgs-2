From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats: Add libconfig format generator
Date: Sun, 30 Jul 2023 17:04:00 +0000
Message-ID: <246115.rc1278592688@nixpkgs.nixlore.dev>
In-Reply-To: <246115.rc1278589888@nixpkgs.nixlore.dev>
References: <246115@nixpkgs.nixlore.dev> <246115.rc1278589888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246115#discussion_r1278592688
X-GitHub-Login: h7x4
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

I don't have a good overview of how the different applications that uses this library tends to use it, so I can't really comment on that.

The biggest reason I see to use list by default, is that it's the most similar to a nix list, in the sense that it can contain values of multiple types. With the exception of `null`, which would be picked up by the format type checker anyway. I think that using lists as a default would almost be plug-and-play, while arrays are the only one that requires extra typechecking, to make sure every value is the same type.
