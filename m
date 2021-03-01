From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmopolitan: init at 0.3
Date: Mon, 01 Mar 2021 12:28:44 +0000
Message-ID: <114628.rc584672162@nixpkgs.nixlore.dev>
In-Reply-To: <114628.patch.5203f119314b@nixpkgs.nixlore.dev>
References: <114628@nixpkgs.nixlore.dev> <114628.patch.5203f119314b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114628#discussion_r584672162
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cosmopolitan/default.nix b/pkgs/development/libraries/cosmopolitan/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/{bin,lib/include}
> +    install o/cosmopolitan.h $out/lib/include
> +    install o/cosmopolitan.a o/libc/crt/crt.o o/ape/ape.{o,lds} $out/lib
> +    cat > $out/bin/cosmoc <<EOF
> +    #!$SHELL
> +    exec ${gcc9Stdenv.cc}/bin/gcc \

```suggestion
    exec ${gcc9Stdenv.cc.targetPrefix}gcc \
```
