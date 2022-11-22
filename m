From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dar: cleanup
Date: Tue, 22 Nov 2022 18:52:36 +0000
Message-ID: <202310.rc1029714516@nixpkgs.nixlore.dev>
In-Reply-To: <202310.rc1029654521@nixpkgs.nixlore.dev>
References: <202310@nixpkgs.nixlore.dev> <202310.rc1029654521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202310#discussion_r1029714516
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/dar/default.nix b/pkgs/tools/backup/dar/default.nix
> @@ -47,20 +45,18 @@ stdenv.mkDerivation rec {
> [...]
> +  hardeningDisable = [ "format" ];
> +
>    postInstall = ''
>      # Disable html help
>      rm -r "$out"/share/dar
>    '';
>  
> -  enableParallelBuilding = true;

Oh! I thought that option was always enabled by default and that's why I removed it. Nice catch.
