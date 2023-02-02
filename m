From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscad: fix lib3mf usage
Date: Thu, 02 Feb 2023 22:21:04 +0000
Message-ID: <214253.rc1095150388@nixpkgs.nixlore.dev>
In-Reply-To: <214253.patch.301ea059039f@nixpkgs.nixlore.dev>
References: <214253@nixpkgs.nixlore.dev> <214253.patch.301ea059039f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214253#discussion_r1095150388
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/openscad/default.nix b/pkgs/applications/graphics/openscad/default.nix
> @@ -73,6 +73,11 @@ mkDerivation rec {
>        "ENABLE_SPNAV=1"
>        "SPNAV_INCLUDEPATH=${libspnav}/include"
>        "SPNAV_LIBPATH=${libspnav}/lib"
> +
> +      # opescad tries to use pkg-config on lib3MF name, instead of the proper lib3fm
> +      # let's help it to find the library
> +      "LIB3MF_INCLUDEPATH=${lib3mf.dev}/include/lib3mf/Bindings/Cpp"
> +      "LIB3MF_LIBPATH=${lib3mf}/lib"

best practice:
```suggestion
      "LIB3MF_INCLUDEPATH=${lib.getDev lib3mf}/include/lib3mf/Bindings/Cpp"
      "LIB3MF_LIBPATH=${lib.getLib lib3mf}/lib"
```
