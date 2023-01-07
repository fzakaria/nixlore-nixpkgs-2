From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Sat, 07 Jan 2023 21:04:32 +0000
Message-ID: <201859.rc1064046970@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#discussion_r1064046970
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/test.nix b/pkgs/build-support/writers/test.nix
> @@ -61,17 +60,6 @@ let
>        print "success\n" if true;
>      '';
>  
> -    pypy2 = writePyPy2Bin "test-writers-pypy2-bin" { libraries = [ pypy2Packages.enum ]; } ''

If we are going to remove the `pypy2` tests we should also remove `pypy3`. `pypy3` also depends on `python2` (or in `pypy2` after #209100 merge).

It is not like `pypy2` is being deprecated though, and with #209100 those tests should pass without issue. So I would drop this commit.
