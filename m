From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepin.dde-file-manager: init at 6.0.13
Date: Tue, 11 Apr 2023 09:53:38 +0000
Message-ID: <225534.rc1162575334@nixpkgs.nixlore.dev>
In-Reply-To: <225534.rc1161892907@nixpkgs.nixlore.dev>
References: <225534@nixpkgs.nixlore.dev> <225534.rc1161892907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225534#discussion_r1162575334
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/core/dde-file-manager/default.nix b/pkgs/desktops/deepin/core/dde-file-manager/default.nix
> @@ -0,0 +1,178 @@
> [...]
> +    "-DVERSION=${version}"
> +    "-DDEEPIN_OS_VERSION=20"
> +  ];
> +
> +  enableParallelBuilding = true;
> +
> +  qtWrapperArgs = [
> +    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ mpv ffmpeg ffmpegthumbnailer gst_all_1.gstreamer gst_all_1.gst-plugins-base ]}"

There is a function with poor generality in deepin-movie: libPath, 
https://github.com/linuxdeepin/deepin-movie-reborn/blob/6b3b48b3be7e122a477f24c8da0e11382e0db06d/src/libdmr/filefilter.cpp#L73-L89

A workaround is patch libPath("libavcodec.so") to "/nix/store/....../libavcodec.so"

Another way is just use QLibrary，this should work with `rpath/runpath`
