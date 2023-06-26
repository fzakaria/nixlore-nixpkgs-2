From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.texlive.binaries: init
Date: Mon, 26 Jun 2023 21:28:03 +0000
Message-ID: <239804.rc1242788372@nixpkgs.nixlore.dev>
In-Reply-To: <239804.rc1241297492@nixpkgs.nixlore.dev>
References: <239804@nixpkgs.nixlore.dev> <239804.rc1241297492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239804#discussion_r1242788372
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/texlive/default.nix b/pkgs/test/texlive/default.nix
> @@ -210,4 +210,113 @@
> [...]
> +          esac
> +
> +          case "$base" in
> +            ${lib.concatStringsSep "|" (ignoreExitCode ++ noArg)})
> +              ignoreExitCode=1 ;;
> +          esac
> +
> +          if testBin ; then : ; else

In this way we lose the exit code, so I added a comment to explain that.
