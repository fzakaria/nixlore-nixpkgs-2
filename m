From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc12, gcc13: always mangle __FILE__ into invalid store path
Date: Wed, 04 Oct 2023 19:36:39 +0000
Message-ID: <255192.rc1346368405@nixpkgs.nixlore.dev>
In-Reply-To: <255192.patch.537176760c8f@nixpkgs.nixlore.dev>
References: <255192@nixpkgs.nixlore.dev> <255192.patch.537176760c8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255192#discussion_r1346368405
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/patches/12/mangle-NIX_STORE-in-__FILE__.patch b/pkgs/development/compilers/gcc/patches/12/mangle-NIX_STORE-in-__FILE__.patch
> @@ -0,0 +1,85 @@
> [...]
> +Mangled successfully.
> +--- a/gcc/file-prefix-map.cc
> ++++ b/gcc/file-prefix-map.cc
> +@@ -60,6 +60,9 @@ add_prefix_map (file_prefix_map *&maps, const char *arg, const char *opt)
> +   maps = map;
> + }
> +
> ++/* Forward declatration for a $NIX_STORE remap hack below. */

```suggestion
+/* Forward declaration for a $NIX_STORE remap hack below. */
```
