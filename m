From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] miru: init at 3.11.6
Date: Wed, 09 Aug 2023 14:30:07 +0000
Message-ID: <238429.rc1288590128@nixpkgs.nixlore.dev>
In-Reply-To: <238429.patch.0259a10d7724@nixpkgs.nixlore.dev>
References: <238429@nixpkgs.nixlore.dev> <238429.patch.0259a10d7724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238429#discussion_r1288590128
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/miru/default.nix b/pkgs/applications/video/miru/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  homepage = "https://github.com/ThaUnknown/miru/";
> +  license = lib.licenses.gpl3Only;
> +  filename = "linux-Miru-${version}.AppImage";
> +in
> +appimageTools.wrapType2 rec {
> +  name = pname;
> +  inherit pname;
> +  inherit version;

since you have the `rec` (it means recursive) there you can just do:
```suggestion
appimageTools.wrapType2 rec {
  pname = "miru";
  name = pname;
  version = "3.11.6";
```
