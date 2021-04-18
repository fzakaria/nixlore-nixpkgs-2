From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-docs: when to prefer passthru.tests over installCheckPhase
Date: Sun, 18 Apr 2021 15:04:54 +0000
Message-ID: <119731.rc615411480@nixpkgs.nixlore.dev>
In-Reply-To: <119731.patch.d09e0be1c487@nixpkgs.nixlore.dev>
References: <119731@nixpkgs.nixlore.dev> <119731.patch.d09e0be1c487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119731#discussion_r615411480
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -706,6 +706,8 @@ to `~/.gdbinit`. GDB will then be able to find debug information installed via `
> 
>  The installCheck phase checks whether the package was installed correctly by running its test suite against the installed directories. The default `installCheck` calls `make installcheck`.
> 
> +If you want to add additional tests that are not part of the source distribution, it is better to add them to `passthru.tests` (see <xref linkend="var-meta-tests"/>) instead. That avoids adding overhead to every build, and allows the tests to be executed independently of the build.

```suggestion
It is better to add tests that are not part of the source distribution to `passthru.tests` (see <xref linkend="var-meta-tests"/>) instead. This avoids adding overhead to every build and enables us to run the tests independently.
```
