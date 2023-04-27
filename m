From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Thu, 27 Apr 2023 19:35:34 +0000
Message-ID: <227420.rc1179602045@nixpkgs.nixlore.dev>
In-Reply-To: <227420.rc1179502769@nixpkgs.nixlore.dev>
References: <227420@nixpkgs.nixlore.dev> <227420.rc1179502769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227420#discussion_r1179602045
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/bin.nix b/pkgs/development/python-modules/torch/bin.nix
> @@ -29,37 +37,62 @@ in buildPythonPackage {
> [...]
> -    done
> +  postFixup = ''
> +    addAutoPatchelfSearchPath "$out/${python.sitePackages}/torch/lib"
> +
> +    patchelf $out/${python.sitePackages}/torch/lib/libcudnn.so.8 --add-needed libcudnn_cnn_infer.so.8
> +
> +    pushd $out/${python.sitePackages}/torch/lib
> +      LIBNVRTC=`ls libnvrtc-* |grep -v libnvrtc-builtins`

Do you mean smth like

for LIBNVRTC in $(ls ... | grep -v ...)
