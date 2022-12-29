From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueprint-compiler: 0.2.0 -> 0.6.0
Date: Thu, 29 Dec 2022 17:42:19 +0000
Message-ID: <208157.rc1059077989@nixpkgs.nixlore.dev>
In-Reply-To: <208157.patch.d34338eaf0db@nixpkgs.nixlore.dev>
References: <208157@nixpkgs.nixlore.dev> <208157.patch.d34338eaf0db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208157#discussion_r1059077989
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/blueprint/default.nix b/pkgs/development/compilers/blueprint/default.nix
> @@ -29,18 +30,32 @@ stdenv.mkDerivation rec {
> [...]
>    propagatedBuildInputs = [
> -    # So that the compiler can find GIR and .ui files
>      gobject-introspection
>    ];
>  
> +  postFixup = ''
> +    makeWrapperArgs="\
> +      --prefix GI_TYPELIB_PATH : $GI_TYPELIB_PATH \

Why add this and GTK 4? I would expect the typelibs to be picked up from the app’s build environment. Inheriting it from blueprint will make it harder to override GTK as well.
