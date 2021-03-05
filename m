From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kodi: cleanup
Date: Fri, 05 Mar 2021 15:50:12 +0000
Message-ID: <115158.rc588408135@nixpkgs.nixlore.dev>
In-Reply-To: <115158.patch.d5242ee214b6@nixpkgs.nixlore.dev>
References: <115158@nixpkgs.nixlore.dev> <115158.patch.d5242ee214b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115158#discussion_r588408135
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/default.nix b/pkgs/applications/video/kodi/default.nix
> @@ -57,41 +57,14 @@ let
> [...]
> -
> -  ffmpeg = kodiDependency rec {
> -    name    = "FFmpeg";
> -    version = "4.3.1";
> -    rev     = "${version}-${rel}-Beta1";
> -    sha256  = "1c5rwlxn6xj501iw7masdv2p6wb9rkmd299lmlkx97sw1kvxvg2w";
> +  ffmpeg = stdenv.mkDerivation rec {
> +    name = "kodi-ffmpeg-4.3.1";

```suggestion
    pname = "kodi-ffmpeg";
    version = "4.3.1";
```
