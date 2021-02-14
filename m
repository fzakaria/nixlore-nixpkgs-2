From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_11: patch to recognize Genode platform triples
Date: Sun, 14 Feb 2021 14:23:29 +0000
Message-ID: <112990.rc575816171@nixpkgs.nixlore.dev>
In-Reply-To: <112990.patch.deed9b9f3c9e@nixpkgs.nixlore.dev>
References: <112990@nixpkgs.nixlore.dev> <112990.patch.deed9b9f3c9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112990#discussion_r575816171
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/11/llvm-genode.patch b/pkgs/development/compilers/llvm/11/llvm-genode.patch
> @@ -0,0 +1,58 @@
> [...]
> +index 6bad18f19244..95459ca997c5 100644
> +--- a/include/llvm/ADT/Triple.h
> ++++ b/include/llvm/ADT/Triple.h
> +@@ -166,6 +166,7 @@ public:
> +     DragonFly,
> +     FreeBSD,
> +     Fuchsia,
> ++    Genode,

Does inserting values in the middle of an enumeration break compatibility with anything we currently could interchange with LLVM on other distributions (I guess some IR kinds are interchangeable)?
