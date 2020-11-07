From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] looking-glass-client: B1 -> B2
Date: Sat, 07 Nov 2020 08:44:59 +0000
Message-ID: <101820.rc519153982@nixpkgs.nixlore.dev>
In-Reply-To: <101820.rc518609621@nixpkgs.nixlore.dev>
References: <101820@nixpkgs.nixlore.dev> <101820.rc518609621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101820#discussion_r519153982
X-GitHub-Login: ghost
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

Yes, thank you for the much more elegant fix!
