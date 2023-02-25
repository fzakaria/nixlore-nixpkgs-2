From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: fix RUNPATH patching
Date: Sat, 25 Feb 2023 15:16:12 +0000
Message-ID: <217044.rc1117937363@nixpkgs.nixlore.dev>
In-Reply-To: <217044.patch.c83dc8d05054@nixpkgs.nixlore.dev>
References: <217044@nixpkgs.nixlore.dev> <217044.patch.c83dc8d05054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217044#discussion_r1117937363
X-GitHub-Login: SomeoneSerge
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

@Atemu is there a reason we only patch these two libraries? Maybe we could just use `nativeBuildInputs = [ cudaPackages.autoAddOpenGLRunpath ]`

I haven't any preferences though
