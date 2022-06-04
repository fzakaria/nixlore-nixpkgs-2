From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apksigner: build from source
Date: Sat, 04 Jun 2022 15:26:20 +0000
Message-ID: <174082.rc889571823@nixpkgs.nixlore.dev>
In-Reply-To: <174082.rc889530562@nixpkgs.nixlore.dev>
References: <174082@nixpkgs.nixlore.dev> <174082.rc889530562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174082#discussion_r889571823
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/apksigner/default.nix b/pkgs/development/tools/apksigner/default.nix
> @@ -1,15 +1,90 @@
> [...]
> -''
> +
> +stdenv.mkDerivation rec {
> +  pname = "apksigner";
> +  version = "33.0.1";
> +
> +  src = fetchgit {
> +    name = pname;

So if we change it to $pname-src it will be build as apksig-src.jar? Hmmm. Probably should be commented.
