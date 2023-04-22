From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Sat, 22 Apr 2023 14:19:04 +0000
Message-ID: <227420.rc1174421755@nixpkgs.nixlore.dev>
In-Reply-To: <227420.rc1174421659@nixpkgs.nixlore.dev>
References: <227420@nixpkgs.nixlore.dev> <227420.rc1174421659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227420#discussion_r1174421755
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/bin.nix b/pkgs/development/python-modules/torch/bin.nix
> @@ -45,21 +67,21 @@ in buildPythonPackage {
> [...]
> -  in ''
> -    find $out/${python.sitePackages}/torch/lib -type f \( -name '*.so' -or -name '*.so.*' \) | while read lib; do
> -      echo "setting rpath for $lib..."
> -      patchelf --set-rpath "${rpath}:$out/${python.sitePackages}/torch/lib" "$lib"
> -      addOpenGLRunpath "$lib"
> -    done
> +  postFixup = ''
> +    addAutoPatchelfSearchPath "$out/${python.sitePackages}/torch/lib"

Additionally, we should verify that none of `$out/${python.sitePackages}/torch/*.so` try to `dlopen()` any of `$out/${python.sitePackages}/torch/lib/*.so` without declaring them in DT_NEEDED
