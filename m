From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdfonts-patcher: init at v2.1.0
Date: Mon, 24 May 2021 06:29:46 +0000
Message-ID: <124042.rc637718482@nixpkgs.nixlore.dev>
In-Reply-To: <124042.patch.62c44350f3ce@nixpkgs.nixlore.dev>
References: <124042@nixpkgs.nixlore.dev> <124042.patch.62c44350f3ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124042#discussion_r637718482
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nerdfonts-patcher/wrapper.nix b/pkgs/data/fonts/nerdfonts-patcher/wrapper.nix
> @@ -0,0 +1,48 @@
> [...]
> +, fontName ? null
> +, glyphFlags ? "-c"
> +}:
> +
> +# assert fontPackage != null;
> +# assert fontName != null;
> +
> +stdenv.mkDerivation rec {

Use runCommand instead of mkDerivation.
