From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fswebcam: fix src url
Date: Sat, 11 Dec 2021 02:43:43 +0000
Message-ID: <150152.rc767078550@nixpkgs.nixlore.dev>
In-Reply-To: <150152.patch.19a86aab1361@nixpkgs.nixlore.dev>
References: <150152@nixpkgs.nixlore.dev> <150152.patch.19a86aab1361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150152#discussion_r767078550
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fswebcam/default.nix b/pkgs/os-specific/linux/fswebcam/default.nix
> @@ -2,11 +2,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "fswebcam";
> -  version = "2020-07-25";
> +  version = "20200725";
>  
>    src = fetchurl {
>      url = "https://www.sanslogic.co.uk/fswebcam/files/fswebcam-${lib.replaceStrings ["."] [""] version}.tar.gz";

To keep the current version (`2020-07-25`):

```suggestion
    url = "https://www.sanslogic.co.uk/fswebcam/files/fswebcam-${lib.replaceStrings ["-"] [""] version}.tar.gz";
```

To keep the changed version (`20200725`):

```suggestion
    url = "https://www.sanslogic.co.uk/fswebcam/files/fswebcam-${version}.tar.gz";
```
