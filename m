From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add buildFontPackage with test
Date: Fri, 24 Jul 2020 20:00:04 +0000
Message-ID: <93533.rc460261106@nixpkgs.nixlore.dev>
In-Reply-To: <93533.patch.073868769e9a@nixpkgs.nixlore.dev>
References: <93533@nixpkgs.nixlore.dev> <93533.patch.073868769e9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93533#discussion_r460261106
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/generic/default.nix b/pkgs/data/fonts/generic/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, ... } @ args:
> +
> +stdenv.mkDerivation ( args // {
> +  pname = "${lib.getName args}";
> +  version = lib.getVersion args;
> +
> +  buildInputs = buildInputs;
> +  nativeBuildInputs = nativeBuildInputs;

Why not just remove this? It would already be passed in `args`.
