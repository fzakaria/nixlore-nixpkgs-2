From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] treewide: switch to fetchFromGitHub part 1
Date: Thu, 23 Dec 2021 22:59:38 +0000
Message-ID: <150542.rc774805421@nixpkgs.nixlore.dev>
In-Reply-To: <150542.patch.1d047ac77efe@nixpkgs.nixlore.dev>
References: <150542@nixpkgs.nixlore.dev> <150542.patch.1d047ac77efe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150542#discussion_r774805421
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/geeqie/default.nix b/pkgs/applications/graphics/geeqie/default.nix
> @@ -7,9 +7,11 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  src = fetchurl {
> -    url = "https://github.com/BestImageViewer/geeqie/archive/refs/tags/v1.6.tar.gz";
> -    sha256 = "0ky248j6n8hszkwwi949i1ypm2l5444byaspaa6564d9rpij01aj";
> +  src = fetchFromGitHub {
> +    owner = "BestImageViewer";
> +    repo = "geeqie";
> +    rev = "v${lib.versions.majorMinor version}";

I think we should just change the `version` to `"1.6"` and set `rev = "v${version}";`
