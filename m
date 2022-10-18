From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ardour: 6.9 -> 7.1
Date: Tue, 18 Oct 2022 22:51:35 +0000
Message-ID: <196290.rc998779621@nixpkgs.nixlore.dev>
In-Reply-To: <196290@nixpkgs.nixlore.dev>
References: <196290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196290#discussion_r998779621
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/ardour6.nix b/pkgs/applications/audio/ardour/ardour6.nix
> @@ -0,0 +1,190 @@
> [...]
> +  postPatch = ''
> +    printf '#include "libs/ardour/ardour/revision.h"\nnamespace ARDOUR { const char* revision = "${version}"; const char* date = ""; }\n' > libs/ardour/revision.cc
> +    sed 's|/usr/include/libintl.h|${glibc.dev}/include/libintl.h|' -i wscript
> +    patchShebangs ./tools/
> +    substituteInPlace libs/ardour/video_tools_paths.cc \
> +      --replace 'ffmpeg_exe = X_("");' 'ffmpeg_exe = X_("${ffmpeg}/bin/ffmpeg");' \
> +      --replace 'ffprobe_exe = X_("");' 'ffprobe_exe = X_("${ffmpeg}/bin/ffprobe");'
> +  '';

Normally we write this after src and before any inputs.
