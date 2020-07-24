From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add buildFontPackage with test
Date: Fri, 24 Jul 2020 21:17:58 +0000
Message-ID: <93533.rc460292413@nixpkgs.nixlore.dev>
In-Reply-To: <93533.rc460261106@nixpkgs.nixlore.dev>
References: <93533@nixpkgs.nixlore.dev> <93533.rc460261106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93533#discussion_r460292413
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

You could make the `test.nix` return function instead of derivation. Example:

https://github.com/NixOS/nixpkgs/blob/7adb91df59d6b024693c1278fdf5acfc498cbb40/pkgs/desktops/gnome-3/default.nix#L4
https://github.com/NixOS/nixpkgs/blob/7adb91df59d6b024693c1278fdf5acfc498cbb40/pkgs/desktops/gnome-3/update.nix#L1-L2
