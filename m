From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpfr: 4.2.0 -> 4.2.0-12
Date: Sat, 19 Aug 2023 21:24:27 +0000
Message-ID: <247182.rc1299269785@nixpkgs.nixlore.dev>
In-Reply-To: <247182.patch.24fb8c14050b@nixpkgs.nixlore.dev>
References: <247182@nixpkgs.nixlore.dev> <247182.patch.24fb8c14050b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247182#discussion_r1299269785
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mpfr/default.nix b/pkgs/development/libraries/mpfr/default.nix
> @@ -9,23 +9,34 @@
> [...]
> +      "https://www.mpfr.org/${name}/${name}.tar.xz"
> +      "mirror://gnu/mpfr/${name}.tar.xz"
>      ];
>      hash = "sha256-BqN43xNQEkjBsttaqXeiyBJq6Emp2be+JUb7Spwm2ZM=";
>    };
> 
> +  patches = builtins.genList
> +    (i: builtins.toPath "${./patches}/patch${if i + 1 < 10 then "0" else ""}${toString (i + 1)}.patch")

The magic number "10" here is error-prone; people will forget to update it.

Could you please have the `./update.sh` script `echo $patch_count > num-patches.nix` and then `./import num-patches.nix`?

Or better yet, just write the actual `[ ./1.patch ./2.patch ./3.patch ]` into a `patches.nix` and import that.
