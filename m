From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] graalvmCEPackages.{js,python,wasm,ruby,llvm}-installable-svm: init at 22.3.1
Date: Tue, 14 Feb 2023 16:27:18 +0000
Message-ID: <216228.rc1106061813@nixpkgs.nixlore.dev>
In-Reply-To: <216228.patch.acf85793075f@nixpkgs.nixlore.dev>
References: <216228@nixpkgs.nixlore.dev> <216228.patch.acf85793075f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216228#discussion_r1106061813
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition/wasm-installable-svm.nix b/pkgs/development/compilers/graalvm/community-edition/wasm-installable-svm.nix
> @@ -0,0 +1,22 @@
> [...]
> +  # TODO: improve this test
> +  graalvmPhases.installCheckPhase = ''
> +    echo "Testing wasm"
> +    $out/bin/wasm --help
> +  '';
> +
> +  # Not supported in aarch64-darwin yet as GraalVM 22.3.1 release
> +  meta.platforms = builtins.filter (p: p != "aarch64-darwin") graalvm-ce.meta.platforms;

Personal taste: I don't like the stringy descriptions of platforms.
