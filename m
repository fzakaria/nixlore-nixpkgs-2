From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goredo: init at 1.21.0
Date: Thu, 20 Jan 2022 07:45:03 +0000
Message-ID: <141769.rc788453779@nixpkgs.nixlore.dev>
In-Reply-To: <141769.rc776255332@nixpkgs.nixlore.dev>
References: <141769@nixpkgs.nixlore.dev> <141769.rc776255332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141769#discussion_r788453779
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/goredo/fix-tests.diff b/pkgs/development/tools/build-managers/goredo/fix-tests.diff
> @@ -0,0 +1,36 @@
> [...]
> +diff -ur goredo-1.4.1/t/redo-sh.tests/clean.do goredo-1.4.1.new/t/redo-sh.tests/clean.do
> +--- goredo-1.4.1/t/redo-sh.tests/clean.do	2021-04-29 14:03:11.000000000 +0200
> ++++ goredo-1.4.1.new/t/redo-sh.tests/clean.do	2021-05-10 15:02:41.607562802 +0200
> +@@ -1,4 +1,4 @@
> + for f in * ; do
> +     [ -d $f ] || continue
> +-    find $f ! -name test -delete
> ++    find $f ! -name test -delete || true

That was not what I meant. When you build it with nix-build then, yes, it fails without the patch, every time. When I do interactive development with nix-shell, though, I may run the tests multiple times, in which case I'd like to keep this line to get the old test results cleaned up.
