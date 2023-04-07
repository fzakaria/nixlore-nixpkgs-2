From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cross compilation fixes
Date: Fri, 07 Apr 2023 23:45:10 +0000
Message-ID: <225103.rc1161026821@nixpkgs.nixlore.dev>
In-Reply-To: <225103.rc1161008908@nixpkgs.nixlore.dev>
References: <225103@nixpkgs.nixlore.dev> <225103.rc1161008908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225103#discussion_r1161026821
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rapidfuzz-cpp/default.nix b/pkgs/development/libraries/rapidfuzz-cpp/default.nix
> @@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
>      catch2_3
>    ];
>  
> -  doCheck = true;
> +  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;

the proper way is to access `finalAttrs.doCheck` like here https://github.com/NixOS/nixpkgs/blob/d682cbf1548727b57ed1071e02399a4109384bb1/pkgs/development/libraries/nlohmann_json/default.nix
