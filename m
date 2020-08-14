From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk_9: init at 9.0.1
Date: Fri, 14 Aug 2020 23:59:16 +0000
Message-ID: <95450.rc470909621@nixpkgs.nixlore.dev>
In-Reply-To: <95450.patch.5ef9d22ef19c@nixpkgs.nixlore.dev>
References: <95450@nixpkgs.nixlore.dev> <95450.patch.5ef9d22ef19c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95450#discussion_r470909621
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/9.x.nix b/pkgs/development/libraries/vtk/9.x.nix
> @@ -0,0 +1,75 @@
> [...]
> +    "-DOPENGL_INCLUDE_DIR=${libGL}/include"
> +    "-DCMAKE_INSTALL_LIBDIR=lib"
> +    "-DCMAKE_INSTALL_INCLUDEDIR=include"
> +    "-DCMAKE_INSTALL_BINDIR=bin"
> +  ]
> +    ++ optional (qtLib != null) [ "-DVTK_Group_Qt:BOOL=ON" ]
> +    ++ optional stdenv.isDarwin [ "-DOPENGL_INCLUDE_DIR=${OpenGL}/Library/Frameworks" ]
> +    ++ optional enablePython [ "-DVTK_WRAP_PYTHON:BOOL=ON" "-DVTK_PYTHON_VERSION:STRING=3"];

these should be optionals, otherwise they are [[str]]
```suggestion
    ++ optionals (qtLib != null) [ "-DVTK_Group_Qt:BOOL=ON" ]
    ++ optionals stdenv.isDarwin [ "-DOPENGL_INCLUDE_DIR=${OpenGL}/Library/Frameworks" ]
    ++ optionals enablePython [
      "-DVTK_WRAP_PYTHON:BOOL=ON"
      "-DVTK_PYTHON_VERSION:STRING=3"
    ];
```
