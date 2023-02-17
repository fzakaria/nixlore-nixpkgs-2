From: "aaronArinder" <aaronArinder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `rover` 0.5.1 -> 0.11.0, with darwin support
Date: Fri, 17 Feb 2023 16:30:14 +0000
Message-ID: <215180.rc1110046144@nixpkgs.nixlore.dev>
In-Reply-To: <215180.rc1109986754@nixpkgs.nixlore.dev>
References: <215180@nixpkgs.nixlore.dev> <215180.rc1109986754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215180#discussion_r1110046144
X-GitHub-Login: aaronArinder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rover/default.nix b/pkgs/development/tools/rover/default.nix
> @@ -3,32 +3,47 @@
> [...]
> -    sha256 = "sha256-wBHMND/xpm9o7pkWMUj9lEtEkzy3mX+E4Dt7qDn6auY=";
> +    sha256 = "sha256-Ei6EeM0+b3EsMoRo38nHO79onT9Oq/cfbiCZhyDYQrc=";
>    };
>  
> -  cargoSha256 = "sha256-n0R2MdAYGsOsYt4x1N1KdGvBZYTALyhSzCGW29bnFU4=";
> +  cargoSha256 = "sha256-+iDU8LPb7P4MNQ8MB5ldbWq4wWRcnbgOmSZ93Z//5O0=";
> +
> +  buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [

waiting for a build on another machine to doublecheck x86 builds and then I'll push a commit removing `openssl`
