From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.mkDerivation: add support for --enable-relocatable
Date: Sat, 19 Nov 2022 01:12:59 +0000
Message-ID: <201776.rc1027003058@nixpkgs.nixlore.dev>
In-Reply-To: <201776.patch.fc7c518d2c1a@nixpkgs.nixlore.dev>
References: <201776@nixpkgs.nixlore.dev> <201776.patch.fc7c518d2c1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201776#discussion_r1027003058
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

Its great having more tests for some of this stuff!

Would you be able to add maybe just a short english comment explaining what exactly is being tested here?  After staring at it for a while, I realized that the idea is that you can copy a package to another location, and it still returns the correct value for `getBinDir`, but it would probably be a little quicker to understand with a short comment.
