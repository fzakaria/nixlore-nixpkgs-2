From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] ffmpeg-5: fix Vulkan builds
Date: Sat, 25 Feb 2023 18:25:00 +0000
Message-ID: <218281.rc1117959505@nixpkgs.nixlore.dev>
In-Reply-To: <218281.patch.2c1ff16299f3@nixpkgs.nixlore.dev>
References: <218281@nixpkgs.nixlore.dev> <218281.patch.2c1ff16299f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218281#discussion_r1117959505
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -342,6 +342,10 @@ stdenv.mkDerivation (finalAttrs: {
>        --replace /usr/local/lib/frei0r-1 ${frei0r}/lib/frei0r-1
>      substituteInPlace doc/filters.texi \
>        --replace /usr/local/lib/frei0r-1 ${frei0r}/lib/frei0r-1
> +  '' + lib.optionalString withVulkan ''
> +    # FIXME: horrible hack, remove for next release
> +    substituteInPlace libavutil/hwcontext_vulkan.c \
> +      --replace VK_EXT_VIDEO_DECODE VK_KHR_VIDEO_DECODE

Is there a patch we could backport instead?
