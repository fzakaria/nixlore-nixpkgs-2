From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Sat, 22 Apr 2023 14:32:30 +0000
Message-ID: <227420.rc1174423191@nixpkgs.nixlore.dev>
In-Reply-To: <227420.patch.64fb4575df7c@nixpkgs.nixlore.dev>
References: <227420@nixpkgs.nixlore.dev> <227420.patch.64fb4575df7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227420#discussion_r1174423191
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchaudio/bin.nix b/pkgs/development/python-modules/torchaudio/bin.nix
> @@ -34,12 +42,14 @@ buildPythonPackage rec {
> [...]
> +  postFixup = let
> +    rpath = lib.makeLibraryPath [ stdenv.cc.cc.lib ];
> +  in ''
> +    find $out/${python.sitePackages}/torchaudio/lib -type f \( -name '*.so' -or -name '*.so.*' \) | while read lib; do
> +      echo "setting rpath for $lib..."
> +      patchelf --set-rpath "${rpath}:$out/${python.sitePackages}/torchaudio/lib" "$lib"
> +      addOpenGLRunpath "$lib"
> +    done

Reminder: still not autopatchelfed
