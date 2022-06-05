From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memtest86+: 5.01-coreboot-002 -> 6.00-beta2
Date: Sun, 05 Jun 2022 20:16:05 +0000
Message-ID: <176049.rc889732483@nixpkgs.nixlore.dev>
In-Reply-To: <176049.patch.8487b21ffbfa@nixpkgs.nixlore.dev>
References: <176049@nixpkgs.nixlore.dev> <176049.patch.8487b21ffbfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176049#discussion_r889732483
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/memtest86+/default.nix b/pkgs/tools/misc/memtest86+/default.nix
> @@ -1,31 +1,35 @@
> [...]
> +  version = "6.00-beta2";
>  
>    src = fetchgit {
> -    url = "https://review.coreboot.org/memtest86plus.git";
> -    rev = "v002";
> -    sha256 = "0cwx20yja24bfknqh1rjb5rl2c0kwnppzsisg1dibbak0l8mxchk";
> +    url = "https://github.com/memtest86plus/memtest86plus";
> +    rev = "v${finalAttrs.version}";

```suggestion
    rev = "v${version}";
```
and add rec which is still faster.
