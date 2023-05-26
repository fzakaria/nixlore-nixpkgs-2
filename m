From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init `nixVersions.minimum` and fix `lib` tests for all Nix versions
Date: Fri, 26 May 2023 19:56:18 +0000
Message-ID: <234070.rc1207270886@nixpkgs.nixlore.dev>
In-Reply-To: <234070.rc1207248942@nixpkgs.nixlore.dev>
References: <234070@nixpkgs.nixlore.dev> <234070.rc1207248942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234070#discussion_r1207270886
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/release.nix b/lib/tests/release.nix
> @@ -2,53 +2,63 @@
> [...]
> +      TEST_LIB=$PWD/lib bash lib/tests/sources.sh
> +
> +      mkdir $out
> +      echo success > $out/${nix.version}
> +    '';
> +
> +in
> +  pkgs.symlinkJoin {

Doesn't quite work without extra complexity because the part consuming this result uses it in `buildInputs`: https://github.com/NixOS/nixpkgs/blob/5f93f5f3d9f7ab15f7b2430706c0c7b1836d468c/pkgs/top-level/make-tarball.nix#L24

which can't handle such recursive attribute sets:

```
$ nix-build pkgs/top-level/release.nix -A tarball
error: Dependency is not of a valid type: element 3 of buildInputs for nixpkgs-tarball-23.11pre1234.abcdef
(use '--show-trace' to show detailed location information)
```

(how have I never seen this error before :o)
