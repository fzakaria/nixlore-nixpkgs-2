From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats: Add libconfig format generator
Date: Sun, 30 Jul 2023 17:05:51 +0000
Message-ID: <246115.rc1278592865@nixpkgs.nixlore.dev>
In-Reply-To: <246115.rc1278589888@nixpkgs.nixlore.dev>
References: <246115@nixpkgs.nixlore.dev> <246115.rc1278589888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246115#discussion_r1278592865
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

On another note, I found a comment about `pkgs.formats.<name>.lib` being reserved to put functions to aid the format. Do you think we should put functions like `mkHex`, `mkOctal` and `mkArray` there, so the module maintainers don't need to care about the underlying representation?
