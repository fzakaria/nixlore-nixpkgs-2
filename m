From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mg,oed,oksh: fix cross-compilation
Date: Sat, 23 Apr 2022 02:01:55 +0000
Message-ID: <169428.rc856762780@nixpkgs.nixlore.dev>
In-Reply-To: <169428.patch.da727b72c93b@nixpkgs.nixlore.dev>
References: <169428@nixpkgs.nixlore.dev> <169428.patch.da727b72c93b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169428#discussion_r856762780
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/mg/default.nix b/pkgs/applications/editors/mg/default.nix
> @@ -11,6 +11,10 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  postPatch = lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
> +    substituteInPlace configure --replace "./conftest" "echo"
> +  '';
> +
>    enableParallelBuilding = true;
>  
>    makeFlags = [ "PKG_CONFIG=${buildPackages.pkg-config}/bin/${buildPackages.pkg-config.targetPrefix}pkg-config" ];

Still used here
