From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quartus-prime-lite: cleanup
Date: Wed, 31 Aug 2022 19:47:32 +0000
Message-ID: <187653.rc959965230@nixpkgs.nixlore.dev>
In-Reply-To: <187653.patch.c73d086a49f5@nixpkgs.nixlore.dev>
References: <187653@nixpkgs.nixlore.dev> <187653.patch.c73d086a49f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187653#discussion_r959965230
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/quartus-prime/quartus.nix b/pkgs/applications/editors/quartus-prime/quartus.nix
> @@ -34,18 +34,18 @@ let
> [...]
> -  homepage = "https://fpgasoftware.intel.com";
> +  # note that download URL below is specific to the version!
>  
> -  require = {name, sha256}: requireFile {
> +  download = {name, sha256}: fetchurl {
>      inherit name sha256;
> -    url = "${homepage}/${lib.versions.majorMinor version}/?edition=lite&platform=linux";
> +    url = "https://downloads.intel.com/akdlm/software/acdsinst/20.1std.1/720/ib_installers/${name}";

```suggestion
    url = "https://downloads.intel.com/akdlm/software/acdsinst/${lib.versions.majorMinor}std.${lib.versions.patch version}/${lib.elemAt (lib.splitVersion version) 4}/ib_installers/${name}";
```
