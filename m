From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gcc: use standard builder instead of custom builder.sh
Date: Fri, 21 Jul 2023 18:32:29 +0000
Message-ID: <237856.rc1270972326@nixpkgs.nixlore.dev>
In-Reply-To: <237856.patch.7621636030c8@nixpkgs.nixlore.dev>
References: <237856@nixpkgs.nixlore.dev> <237856.patch.7621636030c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237856#discussion_r1270972326
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/builder.nix b/pkgs/development/compilers/gcc/common/builder.nix
> @@ -0,0 +1,289 @@
> [...]
> +
> +            "CFLAGS_FOR_BUILD=$EXTRA_FLAGS_FOR_BUILD $EXTRA_LDFLAGS_FOR_BUILD"
> +            "CXXFLAGS_FOR_BUILD=$EXTRA_FLAGS_FOR_BUILD $EXTRA_LDFLAGS_FOR_BUILD"
> +            "FLAGS_FOR_BUILD=$EXTRA_FLAGS_FOR_BUILD $EXTRA_LDFLAGS_FOR_BUILD"
> +
> +            # It seems there is a bug in GCC 5
> +            #"CFLAGS=$EXTRA_FLAGS $EXTRA_LDFLAGS"
> +            #"CXXFLAGS=$EXTRA_FLAGS $EXTRA_LDFLAGS"

This has been commented since it's introduction in 2017 https://github.com/nixos/nixpkgs/commit/d4595b38e90790a2b8ee01a7127889747ba05bb7#diff-7e60bf21d59f0d31c6d1a2c867692b9bcbad6dc8d8611e06e2e7bb91a9e07877R116-R118
