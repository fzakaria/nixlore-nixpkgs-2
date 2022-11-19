From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.mkDerivation: add support for --enable-relocatable
Date: Sat, 19 Nov 2022 19:30:11 +0000
Message-ID: <201776.rc1027132430@nixpkgs.nixlore.dev>
In-Reply-To: <201776.rc1027003058@nixpkgs.nixlore.dev>
References: <201776@nixpkgs.nixlore.dev> <201776.rc1027003058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201776#discussion_r1027132430
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/haskell/pathsModule/default.nix b/pkgs/test/haskell/pathsModule/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +      runCommand "test-bindir-output-${testPkg.name}" { } (''
> +        "${binPath}/pathsModule" | grep "${binPath}"
> +      '' + lib.optionalString relocatable ''
> +        cp -r ${binPath}/.. reloc
> +        ./reloc/bin/pathsModule | grep "$(realpath ./reloc/bin)"
> +      '' + ''
> +        touch $out
> +      '');

I.e. I ran into this:

```
Setup: Library directory of a dependency:
"/nix/store/mii18sn6m2hd1gnxij9kyhgmk1lq8y93-Glob-0.10.2/lib/ghc-9.0.2/x86_64-linux-ghc-9.0.2/Glob-0.10.2-GyyoVNUgmMiE1e6OoNWbDt"
is not relative to the installation prefix:
"/nix/store/p7fbjkcsgg7l6p6gdqy8c0k2cq5g1jid-emanote-0.8.0.0
```
