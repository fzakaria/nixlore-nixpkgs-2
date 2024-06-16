From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factplusplus: init at 1.6.5
Date: Sun, 16 Jun 2024 01:38:45 +0000
Message-ID: <194714.rc1641591772@nixpkgs.nixlore.dev>
In-Reply-To: <194714@nixpkgs.nixlore.dev>
References: <194714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194714#discussion_r1641591772
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/factplusplus/default.nix b/pkgs/applications/science/logic/factplusplus/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mkdir -p $out/lib
> +    install -m 755 FaCT++.{C,JNI,KE,Kernel}/obj/*.{so,o} $out/lib/
> +    install -m 755 FaCT++/obj/FaCT++ $out/bin/FaCT++
> +  '';

```suggestion
  configurePhase = ''
    runHook preConfigure
    
    sed -i 's/OS = MACOSX/OS = LINUX/g' Makefile.include
    printf '%s\n%s\n' '#include <iostream>' "$(cat Kernel/AtomicDecomposer.cpp)" > Kernel/AtomicDecomposer.cpp
    
    runHook postConfigure
  '';

  installPhase = ''
    runHook preInstall
    
    install -Dm755 FaCT++.{C,JNI,KE,Kernel}/obj/*.{so,o} -t $out/lib/
    install -Dm755 FaCT++/obj/FaCT++ -t $out/bin
    
    runHook postInstall
  '';
```
