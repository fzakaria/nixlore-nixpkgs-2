From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk_9: propagate libX11 and libGL on Linux
Date: Mon, 19 Dec 2022 23:11:41 +0000
Message-ID: <206935.rc1052720223@nixpkgs.nixlore.dev>
In-Reply-To: <206935.patch.cf339f3d1446@nixpkgs.nixlore.dev>
References: <206935@nixpkgs.nixlore.dev> <206935.patch.cf339f3d1446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206935#discussion_r1052720223
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
> @@ -51,7 +51,9 @@ in stdenv.mkDerivation rec {
>      ] ++ optionals enablePython [
>        pythonInterpreter
>      ];
> -  propagatedBuildInputs = optionals stdenv.isDarwin [ libobjc ];
> +  propagatedBuildInputs = optionals stdenv.isDarwin [ libobjc ]
> +    ++ optionals (stdenv.isLinux && lib.versionAtLeast majorVersion "9") [ libX11 libGL ];

The expression for several versions is quite convoluted. I'd implement a policy that everything that goes towards support of the latest version and doesn't break older versions is just implemented unconditionally.
