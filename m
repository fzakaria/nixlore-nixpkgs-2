From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-docs: when to prefer passthru.tests over installCheckPhase
Date: Sat, 17 Apr 2021 17:33:36 +0000
Message-ID: <119731.rc615281494@nixpkgs.nixlore.dev>
In-Reply-To: <119731.patch.d09e0be1c487@nixpkgs.nixlore.dev>
References: <119731@nixpkgs.nixlore.dev> <119731.patch.d09e0be1c487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119731#discussion_r615281494
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -706,6 +706,9 @@ to `~/.gdbinit`. GDB will then be able to find debug information installed via `
> 
>  The installCheck phase checks whether the package was installed correctly by running its test suite against the installed directories. The default `installCheck` calls `make installcheck`.
> 
> +Because this adds overhead to every build, it is usually recommended to add the test to
> +<xref linkend="var-meta-tests"/> instead.

My 2c is that I think installCheck is primarily useful for applications that have test-suites in tree (that maybe rely on build system configuration artifacts), that aren't then shipped as part of the package build.

If you as a package maintainer are defining a test, then it probably does make sense to add it as a separate passthru.tests test.
