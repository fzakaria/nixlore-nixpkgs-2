From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Sat, 20 Feb 2021 04:25:02 +0000
Message-ID: <105026.rc579592747@nixpkgs.nixlore.dev>
In-Reply-To: <105026.rc579589761@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev> <105026.rc579589761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#discussion_r579592747
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +let
> +  MacOSX-SDK = stdenvNoCC.mkDerivation rec {
> +    pname = "MacOSX-SDK";
> +    version = "11.0.0";
> +
> +    # https://swscan.apple.com/content/catalogs/others/index-10.16.merged-1.sucatalog
> +    src = fetchurl {
> +      url = "http://swcdn.apple.com/content/downloads/58/37/001-75138-A_59RXKDS8YM/12ksm19hgzscfc7cau3yhecz4vpkps7wbq/CLTools_macOSNMOS_SDK.pkg";

The following is the catalog URL that worked for me:

* https://swscan.apple.com/content/catalogs/others/index-11-10.15-10.14-10.13-10.12-10.11-10.10-10.9-mountainlion-lion-snowleopard-leopard.merged-1.sucatalog

It provides the following (sadly no https, but same sha256):

* http://swcdn.apple.com/content/downloads/46/21/001-89745-A_56FM390IW5/v1um2qppgfdnam2e9cdqcqu2r6k8aa3lis/CLTools_macOSNMOS_SDK.pkg
