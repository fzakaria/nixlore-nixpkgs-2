From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] add libbf, mpdecimal; use packaged libbf for haskellPackages.libbf
Date: Sat, 07 Aug 2021 17:53:18 +0000
Message-ID: <133016.rc684660384@nixpkgs.nixlore.dev>
In-Reply-To: <133016.rc684656835@nixpkgs.nixlore.dev>
References: <133016@nixpkgs.nixlore.dev> <133016.rc684656835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133016#discussion_r684660384
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbf/default.nix b/pkgs/development/libraries/libbf/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +       $CC -o libbf.so -shared libbf.o cutils.o
> +    '';
> +
> +  outputs = [ "out" "dev" ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm755 -t "$out/lib" libbf.${if stdenv.hostPlatform.isStatic then "a" else "so"}

Ah right, that would indeed be much simpler. I'll have to try darwin later iirc we have some hook that renames dynamic libraries correctly?
