From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] os-specific/linux: replace name with pname&version
Date: Fri, 27 Aug 2021 23:56:12 +0000
Message-ID: <135921.rc697770225@nixpkgs.nixlore.dev>
In-Reply-To: <135921.patch.540499bf10a4@nixpkgs.nixlore.dev>
References: <135921@nixpkgs.nixlore.dev> <135921.patch.540499bf10a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135921#discussion_r697770225
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fswebcam/default.nix b/pkgs/os-specific/linux/fswebcam/default.nix
> @@ -1,10 +1,11 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "fswebcam-20200725";
> +  pname = "fswebcam";
> +  version = "2020-07-25";
>  
>    src = fetchurl {
> -    url = "https://www.sanslogic.co.uk/fswebcam/files/${name}.tar.gz";
> +    url = "https://www.sanslogic.co.uk/fswebcam/files/${lib.replaceStrings ["."] [""] version}.tar.gz";

```suggestion
    url = "https://www.sanslogic.co.uk/fswebcam/files/fswebcam-${lib.replaceStrings ["."] [""] version}.tar.gz";
```
