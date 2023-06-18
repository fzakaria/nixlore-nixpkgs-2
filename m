From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blueprint-compiler: 0.6.0 -> 0.8.1
Date: Sun, 18 Jun 2023 15:34:35 +0000
Message-ID: <238303.rc1233326841@nixpkgs.nixlore.dev>
In-Reply-To: <238303.patch.74d8cf6138d4@nixpkgs.nixlore.dev>
References: <238303@nixpkgs.nixlore.dev> <238303.patch.74d8cf6138d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238303#discussion_r1233326841
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/blueprint/default.nix b/pkgs/development/compilers/blueprint/default.nix
> @@ -36,14 +46,37 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  FONTCONFIG_FILE = makeFontsConf { fontDirectories = [ ]; };
> +
> +  # Fontconfig error: No writable cache directories
> +  preBuild = ''
> +    export XDG_CACHE_HOME="$(mktemp -d)"
> +  '';
> +
> +  checkInputs = [

These should go to `nativeCheckInputs` too.
