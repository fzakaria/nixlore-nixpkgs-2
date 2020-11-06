From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] looking-glass-client: B1 -> B2
Date: Fri, 06 Nov 2020 08:59:57 +0000
Message-ID: <101820.rc518609621@nixpkgs.nixlore.dev>
In-Reply-To: <101820.patch.56fb786f8239@nixpkgs.nixlore.dev>
References: <101820@nixpkgs.nixlore.dev> <101820.patch.56fb786f8239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101820#discussion_r518609621
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/looking-glass-client/default.nix b/pkgs/applications/virtualization/looking-glass-client/default.nix
> @@ -1,35 +1,33 @@
> [...]
>  
> -  installPhase = ''
> -    mkdir -p $out/bin
> -    mv looking-glass-client $out/bin
> +  # Fix some sort of AVX compiler problem.
> +  preConfigure = ''
> +    sed -i "s/-ggdb>\"/-ggdb>\"\n  \"-mavx\"/" CMakeLists.txt
>    '';

Does this work?

```suggestion
  # Fix some sort of AVX compiler problem.
  NIX_CFLAGS_COMPILE = "-mavx";
```
