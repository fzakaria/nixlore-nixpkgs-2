From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmopolitan: init at 0.3
Date: Mon, 01 Mar 2021 12:29:43 +0000
Message-ID: <114628.rc584672778@nixpkgs.nixlore.dev>
In-Reply-To: <114628.patch.5203f119314b@nixpkgs.nixlore.dev>
References: <114628@nixpkgs.nixlore.dev> <114628.patch.5203f119314b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114628#discussion_r584672778
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cosmopolitan/default.nix b/pkgs/development/libraries/cosmopolitan/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +      -fuse-ld=bfd -Wl,-T,$out/lib/ape.lds \
> +      -include $out/lib/{include/cosmopolitan.h,crt.o,ape.o,cosmopolitan.a}
> +    EOF
> +    chmod +x $out/bin/cosmoc
> +    runHook postInstall
> +  '';
> +
> +  passthru.tests = {

Disable tests if `gcc9Stdenv.buildPlatform != gcc9Stdenv.hostPlatform`
