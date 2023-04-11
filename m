From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghostscript: 9.56.1 -> 10.01.1
Date: Tue, 11 Apr 2023 22:53:36 +0000
Message-ID: <225815.rc1163405354@nixpkgs.nixlore.dev>
In-Reply-To: <225815.patch.a0878852ff60@nixpkgs.nixlore.dev>
References: <225815@nixpkgs.nixlore.dev> <225815.patch.a0878852ff60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225815#discussion_r1163405354
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/ghostscript/default.nix b/pkgs/misc/ghostscript/default.nix
> @@ -30,11 +53,11 @@ let
> [...]
>    pname = "ghostscript${lib.optionalString (x11Support) "-with-X"}";
> -  version = "9.56.1";
> +  version = "10.01.1";
>  
>    src = fetchurl {
> -    url = "https://github.com/ArtifexSoftware/ghostpdl-downloads/releases/download/gs9${lib.versions.minor version}${lib.versions.patch version}/ghostscript-${version}.tar.xz";
> -    sha512 = "22ysgdprh960rxmxyk2fy2my47cdrhfhbrwar1955hvad54iw79l916drp92wh3qzbxw6z40i70wk00vz8bn2ryig7qgpc1q01m2npy";
> +    url = "https://github.com/ArtifexSoftware/ghostpdl-downloads/releases/download/gs${lib.versions.major version}${lib.versions.minor version}${lib.versions.patch version}/ghostscript-${version}.tar.xz";

```suggestion
    url = "https://github.com/ArtifexSoftware/ghostpdl-downloads/releases/download/gs${lib.replaceStrings ["."] [""] version}/ghostscript-${version}.tar.xz";
```
might be shorter
