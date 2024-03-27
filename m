From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-studio-plugins.obs-backgroundremoval: 0.5.16 -> 1.1.13
Date: Wed, 27 Mar 2024 23:46:33 +0000
Message-ID: <230775.rc1542158332@nixpkgs.nixlore.dev>
In-Reply-To: <230775.patch.c136052f53f7@nixpkgs.nixlore.dev>
References: <230775@nixpkgs.nixlore.dev> <230775.patch.c136052f53f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230775#discussion_r1542158332
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/default.nix
> @@ -2,44 +2,52 @@
> [...]
> +  nativeBuildInputs = [ cmake ninja ];
> +  buildInputs = [ obs-studio onnxruntime opencv qt6.qtbase curl ];
>  
>    dontWrapQtApps = true;
>  
>    cmakeFlags = [
> +    "--preset linux-x86_64"
> +    "-DCMAKE_MODULE_PATH:PATH=/build/source/cmake"

We should use a relative path here
