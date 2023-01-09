From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Glaxnimate: init at 0.5.1
Date: Mon, 09 Jan 2023 10:00:22 +0000
Message-ID: <209669.rc1064458532@nixpkgs.nixlore.dev>
In-Reply-To: <209669.rc1064136885@nixpkgs.nixlore.dev>
References: <209669@nixpkgs.nixlore.dev> <209669.rc1064136885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209669#discussion_r1064458532
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/glaxnimate/default.nix b/pkgs/applications/video/glaxnimate/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +  buildInputs = [
> +    zlib
> +    potrace
> +    ffmpeg
> +    # gst_all_1.gst-libav # Note that since gst-libav-1.6, libav is actually ffmpeg
> +    libarchive
> +    python3

Yeah, I agree with @turion , these are libraries/binaries used at runtime so I see no reasons why to put them in `nativeBuildInputs` that should only contain stuff needed to configure the build process (see some files provided by qttools here for instance https://github.com/qt/qttools/blob/dev/src/qtdiag/qtdiag.cpp)
