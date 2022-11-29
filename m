From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] habitat: 0.90.6 -> 1.6.614
Date: Tue, 29 Nov 2022 16:08:46 +0000
Message-ID: <203070.rc1034957993@nixpkgs.nixlore.dev>
In-Reply-To: <203070.patch.6cf3af1e5e6b@nixpkgs.nixlore.dev>
References: <203070@nixpkgs.nixlore.dev> <203070.patch.6cf3af1e5e6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203070#discussion_r1034957993
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/habitat/default.nix b/pkgs/applications/networking/cluster/habitat/default.nix
> @@ -1,38 +1,57 @@
> [...]
> +  cargoSha256 = "14b6sV2QjlEqbDsJwnfbyRVUbeskacq39cSR1blYBrg=";
>  
>    nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ libsodium libarchive openssl zeromq ];
>  
> -  cargoBuildFlags = ["--package hab"];
> +  buildInputs = [
> +    perl # used by openssl-sys to configure

Then it most likely should go to nativeBuildInputs
