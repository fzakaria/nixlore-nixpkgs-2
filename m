From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Fri, 28 Apr 2023 23:12:40 +0000
Message-ID: <227420.rc1180873715@nixpkgs.nixlore.dev>
In-Reply-To: <227420.patch.b5a3a12884b5@nixpkgs.nixlore.dev>
References: <227420@nixpkgs.nixlore.dev> <227420.patch.b5a3a12884b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227420#discussion_r1180873715
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/bin.nix b/pkgs/development/python-modules/torch/bin.nix
> @@ -29,37 +34,65 @@ in buildPythonPackage {
> [...]
> -    done
> +  postFixup = ''
> +    addAutoPatchelfSearchPath "$out/${python.sitePackages}/torch/lib"
> +
> +    patchelf $out/${python.sitePackages}/torch/lib/libcudnn.so.8 --add-needed libcudnn_cnn_infer.so.8
> +
> +    pushd $out/${python.sitePackages}/torch/lib || exit 1
> +      for LIBNVRTC in ./libnvrtc*so

Oh, the actual file seems to end with a version number: `libnvrtc-672ee683.so.11.2`. Maybe we make it just `./libnvrtc*`
