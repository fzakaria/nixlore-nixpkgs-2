From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc12, gcc13: always mangle __FILE__ into invalid store path
Date: Sun, 24 Sep 2023 09:59:30 +0000
Message-ID: <255192.rc1335155232@nixpkgs.nixlore.dev>
In-Reply-To: <255192.rc1335152418@nixpkgs.nixlore.dev>
References: <255192@nixpkgs.nixlore.dev> <255192.rc1335152418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255192#discussion_r1335155232
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/patches/12/mangle-NIX_STORE-in-__FILE__.patch b/pkgs/development/compilers/gcc/patches/12/mangle-NIX_STORE-in-__FILE__.patch
> @@ -0,0 +1,85 @@
> [...]
> + store path
> +
> +Without the change `__FILE__` used in static inline functions in headers
> +embed paths to header files into executable images. For local headers
> +it's not a problem, but for headers in `/nix/store` this causes `-dev`
> +inputs to be retained in runtime closure.
> +
> +Typical examples are `nix` -> `nlonhamm_json` and `pipewire` ->

Oh, good catch! Fixed typo in 3 places.
