From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc13, gccgo13, gfortran13, gnat13: init at 13.1.0
Date: Wed, 26 Apr 2023 20:47:21 +0000
Message-ID: <228388.rc1178382798@nixpkgs.nixlore.dev>
In-Reply-To: <228388.patch.4b8b00f56c2c@nixpkgs.nixlore.dev>
References: <228388@nixpkgs.nixlore.dev> <228388.patch.4b8b00f56c2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228388#discussion_r1178382798
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15133,6 +15177,22 @@ with pkgs;
>      meta.broken = stdenv.hostPlatform.isDarwin;
>    });
>  
> +  # Does not build yet:
> +  #   ld: warning: libgcc_s.so.1, needed by .../libgo/.libs/libgo.so,
> +  #     not found (try using -rpath or -rpath-link)
> +  #   libgo.so: undefined reference to `_Unwind_RaiseException@GCC_3.0'

I think we can still uncomment `gccgo13`, the failure should be the same as for `gccgo12` on master...
