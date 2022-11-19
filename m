From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.mkDerivation: add support for --enable-relocatable
Date: Sat, 19 Nov 2022 08:36:06 +0000
Message-ID: <201776.rc1027057331@nixpkgs.nixlore.dev>
In-Reply-To: <201776.rc1027003058@nixpkgs.nixlore.dev>
References: <201776@nixpkgs.nixlore.dev> <201776.rc1027003058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201776#discussion_r1027057331
X-GitHub-Login: cdepillabout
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

Ah, that's unfortunate.  It sounded like it might be a nice feature.
