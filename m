From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] graalvmCEPackages.{js,python,wasm,ruby,llvm}-installable-svm: init at 22.3.1
Date: Tue, 14 Feb 2023 16:39:11 +0000
Message-ID: <216228.rc1106076638@nixpkgs.nixlore.dev>
In-Reply-To: <216228.patch.3926d8c482fc@nixpkgs.nixlore.dev>
References: <216228@nixpkgs.nixlore.dev> <216228.patch.3926d8c482fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216228#discussion_r1106076638
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition/ruby-installable-svm.nix b/pkgs/development/compilers/graalvm/community-edition/ruby-installable-svm.nix
> @@ -0,0 +1,35 @@
> [...]
> +    patchelf $out/languages/ruby/lib/mri/openssl.so \
> +      --replace-needed libssl.so.10 libssl.so \
> +      --replace-needed libcrypto.so.10 libcrypto.so
> +  '';
> +
> +  graalvmPhases.installCheckPhase = ''
> +    echo "Testing TruffleRuby"
> +    # Hide warnings about wrong locale

So it should effectively be

```suggestion
    # Fixup/Silence warnings about wrong locale
```
