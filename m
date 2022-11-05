From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Sat, 05 Nov 2022 21:23:10 +0000
Message-ID: <189977.rc1014728550@nixpkgs.nixlore.dev>
In-Reply-To: <189977.rc1011945775@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.rc1011945775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1014728550
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/swiftpm/patches/fix-clang-cxx.patch b/pkgs/development/compilers/swift/swiftpm/patches/fix-clang-cxx.patch
> @@ -0,0 +1,121 @@
> +Swiftpm may invoke clang, not clang++, to compile C++. Our cc-wrapper also

For swiftpm, it'd be quite simple, I think. We just need to detect `-std=` with one of the C++ variants.

I realize this patch isn't particularly small, but I was hesitant to modify cc-wrapper in this already large PR. It'd cause a big rebuild on Linux as well. So I prefer we do it separately.
