From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raysession: Add bash to buildInputs
Date: Thu, 27 Apr 2023 16:48:25 +0000
Message-ID: <227970.rc1179447799@nixpkgs.nixlore.dev>
In-Reply-To: <227970.rc1175475373@nixpkgs.nixlore.dev>
References: <227970@nixpkgs.nixlore.dev> <227970.rc1175475373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227970#discussion_r1179447799
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/raysession/default.nix b/pkgs/applications/audio/raysession/default.nix
> @@ -24,7 +24,7 @@ buildPythonApplication rec {
>      which   # which to find lrelease.
>    ];
>    buildInputs = [ libjack2 ];
> -  propagatedBuildInputs = [ pydbus pyliblo pyqt5 ];
> +  propagatedBuildInputs = [ pydbus pyliblo pyqt5 bash ];

For example if the header files included some header then the package containing the included header should be in propagatedBuildInputs so the dependants could compile properly

it's a similar case with the python libs

the bash shebangs will be patched at build time so it doesn't have to be propagated

propagatedX is basically a hack for impure imports and such
