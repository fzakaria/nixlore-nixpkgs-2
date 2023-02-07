From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/stdenv: clarify default check target
Date: Tue, 07 Feb 2023 11:17:19 +0000
Message-ID: <212642.rc1098524733@nixpkgs.nixlore.dev>
In-Reply-To: <212642.patch.edb26159dba8@nixpkgs.nixlore.dev>
References: <212642@nixpkgs.nixlore.dev> <212642.patch.edb26159dba8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212642#discussion_r1098524733
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -646,7 +646,7 @@ See the [build phase](#var-stdenv-makeFlags) for details.
>  
>  ##### `checkTarget` {#var-stdenv-checkTarget}
>  
> -The make target that runs the tests. Defaults to `check`.
> +The make target that runs the tests. Defaults to `check` if it exists, otherwise `test`; if neither is found, do nothing.

```suggestion
The Make target that runs the tests.
By default, use `check` if it exists, otherwise `test`; if neither is found, do nothing.
```

Capitalising the software project name helps distinguish it from the verb. I'm also fine with using `make`. The second sentence confused me, because it switched subjects after the semicolon. The variable *defaults* to something, but whatever uses it *does* something.

It would be worthwhile to note what happens if the target one specifies explicitly does not exist.
