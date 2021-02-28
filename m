From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmopolitan: init at 0.3
Date: Sun, 28 Feb 2021 10:16:02 +0000
Message-ID: <114628.rc584272116@nixpkgs.nixlore.dev>
In-Reply-To: <114628.patch.5203f119314b@nixpkgs.nixlore.dev>
References: <114628@nixpkgs.nixlore.dev> <114628.patch.5203f119314b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114628#discussion_r584272116
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cosmopolitan/default.nix b/pkgs/development/libraries/cosmopolitan/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +      ${stdenv.cc}/bin/gcc -g -O -static -nostdlib -nostdinc -fno-pie -no-pie -mno-red-zone -o hello.com.dbg hello.c \
> +        -fuse-ld=bfd -Wl,-T,${cosmopolitan}/lib/ape.lds -include ${cosmopolitan}/lib/include/cosmopolitan.h ${cosmopolitan}/lib/crt.o ${cosmopolitan}/lib/ape.o ${cosmopolitan}/lib/cosmopolitan.a
> +      ${stdenv.cc.bintools.bintools_bin}/bin/objcopy -S -O binary hello.com.dbg hello.com
> +      ./hello.com
> +      printf "test successful" > $out
> +    '';
> +  };
> +  meta = with lib; {

```suggestion
  };

  meta = with lib; {
```
