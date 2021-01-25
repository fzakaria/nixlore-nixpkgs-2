From: "TerrorJack" <TerrorJack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix ar command path in GHC
Date: Mon, 25 Jan 2021 09:53:05 +0000
Message-ID: <110695.rc563590346@nixpkgs.nixlore.dev>
In-Reply-To: <110695.rc563428002@nixpkgs.nixlore.dev>
References: <110695@nixpkgs.nixlore.dev> <110695.rc563428002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110695#discussion_r563590346
X-GitHub-Login: TerrorJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/respect-ar-path.patch b/pkgs/development/compilers/ghc/respect-ar-path.patch
> @@ -0,0 +1,25 @@
> +diff -urd a/aclocal.m4 b/aclocal.m4

We can't use the upstream patch in this case. The upstream patch only fixes `aclocal.m4`, but the source tarballs we fetch from upstream contains auto-generated `configure` script which also needs to be patched, so the in-tree patch needs to patch `configure` as well.
