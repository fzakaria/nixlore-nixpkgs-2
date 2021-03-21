From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bearssl: init at 0.6 & s6-networking bearssl backend
Date: Sun, 21 Mar 2021 19:38:49 +0000
Message-ID: <117136.rc598327141@nixpkgs.nixlore.dev>
In-Reply-To: <117136.patch.bee7f7cf7627@nixpkgs.nixlore.dev>
References: <117136@nixpkgs.nixlore.dev> <117136.patch.bee7f7cf7627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117136#discussion_r598327141
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bearssl/default.nix b/pkgs/development/libraries/bearssl/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  installPhase = ''
> +    install -D build/brssl $bin/brssl
> +    install -D build/testcrypto $bin/testcrypto
> +    install -Dm644 build/libbearssl.so $lib/lib/libbearssl.so
> +    install -Dm644 build/libbearssl.a $lib/lib/libbearssl.a
> +    install -Dm644 -t $dev/include inc/*.h
> +    touch $out
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    install -D build/brssl $bin/brssl
    install -D build/testcrypto $bin/testcrypto
    install -Dm644 build/libbearssl.so $lib/lib/libbearssl.so
    install -Dm644 build/libbearssl.a $lib/lib/libbearssl.a
    install -Dm644 -t $dev/include inc/*.h
    touch $out
    runHook postInstall
  '';
```
