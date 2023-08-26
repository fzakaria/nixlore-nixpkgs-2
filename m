From: "neosam" <neosam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] natural-pong: init at 0.1.0
Date: Sat, 26 Aug 2023 21:57:22 +0000
Message-ID: <234019.rc1306570118@nixpkgs.nixlore.dev>
In-Reply-To: <234019.rc1233315501@nixpkgs.nixlore.dev>
References: <234019@nixpkgs.nixlore.dev> <234019.rc1233315501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234019#discussion_r1306570118
X-GitHub-Login: neosam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/natural-pong/default.nix b/pkgs/games/natural-pong/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +in rustPlatform.buildRustPackage {
> +  pname = "natural-pong";
> +  version = "0.1.0";
> +  cargoHash = "sha256-jfeQjZrGyGXQ298naakiDpSlbl116ZKyi0RBkLnlwsA=";
> +
> +  buildInputs = buildInputs;
> +  nativeBuildInputs = nativeBuildInputs;
> +  LD_LIBRARY_PATH = lib.makeLibraryPath buildInputs;

LD_LIBRARY_PATH defines the path where the binary should search for the libraries. The application will search for several libraries like xorg and wayland.

I've used this documentation and modified it: https://github.com/bevyengine/bevy/blob/main/docs/linux_dependencies.md#nix

I guess a let statement is still required since finalAttrs doesn't work here.
