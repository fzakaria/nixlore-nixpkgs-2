From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.texlive.binaries: init
Date: Sun, 25 Jun 2023 21:52:45 +0000
Message-ID: <239804.rc1241297389@nixpkgs.nixlore.dev>
In-Reply-To: <239804.patch.3b872eb4383c@nixpkgs.nixlore.dev>
References: <239804@nixpkgs.nixlore.dev> <239804.patch.3b872eb4383c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239804#discussion_r1241297389
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/texlive/default.nix b/pkgs/test/texlive/default.nix
> @@ -210,4 +210,113 @@
> [...]
> +        cp "$testTex" test.tex
> +
> +        testBin () {
> +          if [[ -z "$ignoreExitCode" ]] ; then
> +            "$bin" $args >"$out/$base.log" 2>&1
> +            return $?
> +          else
> +            "$bin" $args >"$out/$base.log" 2>&1 || :

```suggestion
            "$bin" $args >"$out/$base.log" 2>&1
```
The return code is discarded anyway, so `|| :` doesn't do anything here.  As `testBin` is called inside an if-condition, everything inside it is considered “tested” and `set -e` won't complain.
