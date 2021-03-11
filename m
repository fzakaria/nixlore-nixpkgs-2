From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] kodi: plugins cleanup
Date: Thu, 11 Mar 2021 01:40:58 +0000
Message-ID: <115871.rc592005046@nixpkgs.nixlore.dev>
In-Reply-To: <115871.patch.901b43d439db@nixpkgs.nixlore.dev>
References: <115871@nixpkgs.nixlore.dev> <115871.patch.901b43d439db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115871#discussion_r592005046
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
> @@ -0,0 +1,251 @@
> [...]
> +      owner   = "xbmc";
> +      repo    = "FFmpeg";
> +      rev     = "${version}-${rel}-Beta1";
> +      sha256  = "1c5rwlxn6xj501iw7masdv2p6wb9rkmd299lmlkx97sw1kvxvg2w";
> +    };
> +    preConfigure = ''
> +      cp ${kodi_src}/tools/depends/target/ffmpeg/{CMakeLists.txt,*.cmake} .
> +      sed -i 's/ --cpu=''${CPU}//' CMakeLists.txt

If it is possible this should be converted to substituteInPlace which does not silently fail.
