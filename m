From: "rbvermaa" <rbvermaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Too many old Julia versions, 1.5 is not packaged, and all versions fail in tests
Date: Fri, 17 Jul 2020 11:08:45 +0000
Message-ID: <91930.c660046677@nixpkgs.nixlore.dev>
In-Reply-To: <91930@nixpkgs.nixlore.dev>
References: <91930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91930#issuecomment-660046677
X-GitHub-Login: rbvermaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We did the same for a while using code similar to this:
```
  patchJuliaBinaryLinux = args:
    stdenv.mkDerivation ({
      installPhase = ''
        cp -R . $out
        if [[ ! -e $out/lib/julia/libz.so.1 ]]; then
          ln -s ${zlib}/lib/libz.so.1 $out/lib/julia/libz.so.1
          ln -s ${zlib}/lib/libz.so $out/lib/julia/libz.so
        fi
        for i in $out/bin/*; do
          patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
                   $i
          done
        '';
        dontStrip = true;
      } // args);

....

     julia_14_binary =
       patchJuliaBinaryLinux rec {
         version = "1.4.2";
         name = "julia-${version}";
         src = builtins.fetchTarball "https://julialang-s3.julialang.org/bin/linux/x64/1.4/julia-${version}-linux-x86_64.tar.gz";
       };

```

Unfortunately, we actually sometimes need to patch Julia, so we switched to the julia expressions from source, that I posted earlier.
