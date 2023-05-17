From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sanjuuni: 0.3 -> 0.4
Date: Wed, 17 May 2023 14:25:57 +0000
Message-ID: <218516.rc1196609550@nixpkgs.nixlore.dev>
In-Reply-To: <218516.rc1195589666@nixpkgs.nixlore.dev>
References: <218516@nixpkgs.nixlore.dev> <218516.rc1195589666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218516#discussion_r1196609550
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/sanjuuni/default.nix b/pkgs/tools/graphics/sanjuuni/default.nix
> @@ -4,27 +4,27 @@
>  , pkg-config
>  , ffmpeg
>  , poco
> +, ocl-icd
> +, opencl-clhpp
> +  # Opts
> +, withOpenCL ? true

> OpenCL is not exactly a light dependency

That's not true. We already depend on ffmpeg which is gigantic compared to the two cl packages. snjuuni has a runtime closure of 582.31 MiB with cl and I couldn't test it without it because it didn't compile but I build ocl-icd and opencl-clhpp which have combined a closure size without glibc of not even 1 MiB. Totally ignorable here.
