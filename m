From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: fix RUNPATH patching
Date: Sat, 25 Feb 2023 18:44:45 +0000
Message-ID: <217044.rc1117961886@nixpkgs.nixlore.dev>
In-Reply-To: <217044.rc1117937363@nixpkgs.nixlore.dev>
References: <217044@nixpkgs.nixlore.dev> <217044.rc1117937363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217044#discussion_r1117961886
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -653,9 +653,9 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    # Set RUNPATH so that libnvcuvid and libcuda in /run/opengl-driver(-32)/lib can be found.
>    # See the explanation in addOpenGLRunpath.
> -  postFixup = optionalString stdenv.isLinux ''
> -    addOpenGLRunpath $out/lib/libavcodec.so
> -    addOpenGLRunpath $out/lib/libavutil.so
> +  postFixup = optionalString (stdenv.isLinux && withLib) ''
> +    addOpenGLRunpath ${placeholder "lib"}/lib/libavcodec.so
> +    addOpenGLRunpath ${placeholder "lib"}/lib/libavutil.so

Might be because only those two depend on anything GL? It was like this before I refactored it.

I'm not familiar with this hook; what does it do? From the name it seems cuda-specific, no?
