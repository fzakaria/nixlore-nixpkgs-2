From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wolfram-engine: init at 13.0.1
Date: Tue, 05 Apr 2022 13:06:29 +0000
Message-ID: <166909.rc842762725@nixpkgs.nixlore.dev>
In-Reply-To: <166909.patch.2055f8530493@nixpkgs.nixlore.dev>
References: <166909@nixpkgs.nixlore.dev> <166909.patch.2055f8530493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166909#discussion_r842762725
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/wolfram-engine/default.nix b/pkgs/applications/science/math/wolfram-engine/default.nix
> @@ -0,0 +1,160 @@
> [...]
> +    echo "=== Running MathInstaller ==="
> +    ./MathInstaller -auto -createdir=y -execdir=$out/bin -targetdir=$out/libexec/${dirName} -silent
> +
> +    # Fix library paths
> +    cd $out/libexec/${dirName}/Executables
> +    for path in MathKernel WolframKernel WolframPlayer math mcc wolfram wolframplayer; do
> +      sed -i -e "2iexport LD_LIBRARY_PATH=${zlib}/lib:${stdenv.cc.cc.lib}/lib:${libssh2}/lib:\''${LD_LIBRARY_PATH}\n" $path
> +    done

We should use makeWrapper if possible.
