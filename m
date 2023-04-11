From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepin.dde-file-manager: init at 6.0.13
Date: Tue, 11 Apr 2023 21:20:40 +0000
Message-ID: <225534.rc1163346477@nixpkgs.nixlore.dev>
In-Reply-To: <225534.rc1161892907@nixpkgs.nixlore.dev>
References: <225534@nixpkgs.nixlore.dev> <225534.rc1161892907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225534#discussion_r1163346477
X-GitHub-Login: SuperSandro2000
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

> A workaround is patch libPath("libavcodec.so") to "/nix/store/....../libavcodec.so"

that would avoid the issue I described or using QLibrary
