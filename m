From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apksigner: build from source
Date: Sat, 04 Jun 2022 14:26:14 +0000
Message-ID: <174082.rc889549487@nixpkgs.nixlore.dev>
In-Reply-To: <174082.rc889530562@nixpkgs.nixlore.dev>
References: <174082@nixpkgs.nixlore.dev> <174082.rc889530562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174082#discussion_r889549487
X-GitHub-Login: linsui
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

IIRC `fetchgit` uses the repo name as `name` so it's more confusing. And `fetchgit` uses `name` as the directory name instead of source. Without this the source root is apksig and gradle uses this as the project name. So it will build a apksig.jar.
