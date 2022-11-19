From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.mkDerivation: add support for --enable-relocatable
Date: Sat, 19 Nov 2022 02:06:16 +0000
Message-ID: <201776.rc1027015388@nixpkgs.nixlore.dev>
In-Reply-To: <201776.rc1027003058@nixpkgs.nixlore.dev>
References: <201776@nixpkgs.nixlore.dev> <201776.rc1027003058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201776#discussion_r1027015388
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

Yes, cleaning this up was the plan – however, I think we can just toss this whole PR into the garbage bin. Unfortunately it seems that Cabal requires the world (except for the core libs it seems) to be located under the same prefix for ` --enable-relocatable` to work, so it won't fly for anything in nixpkgs except trivial examples such as the one in this PR.
