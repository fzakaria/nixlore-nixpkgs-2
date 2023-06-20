From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maven: refactor
Date: Tue, 20 Jun 2023 16:38:02 +0000
Message-ID: <238764.rc1235525959@nixpkgs.nixlore.dev>
In-Reply-To: <238764.rc1235495012@nixpkgs.nixlore.dev>
References: <238764@nixpkgs.nixlore.dev> <238764.rc1235495012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238764#discussion_r1235525959
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/apache-maven/default.nix b/pkgs/development/tools/build-managers/apache-maven/default.nix
> @@ -1,21 +1,43 @@
> [...]
>    nativeBuildInputs = [ makeWrapper ];
>  
> -  inherit jdk;
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/maven
> +    cp -r ${finalAttrs.pname}-${finalAttrs.version}/* $out/maven

Yes, except perhaps for `LICENSE` / `NOTICE` / `README.txt`, which are present on Arch Linux, anyway.
