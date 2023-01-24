From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Tue, 24 Jan 2023 08:19:32 +0000
Message-ID: <212328.rc1084931579@nixpkgs.nixlore.dev>
In-Reply-To: <212328@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1084931579
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flutter-engine/package.nix b/pkgs/development/libraries/flutter-engine/package.nix
> @@ -0,0 +1,177 @@
> [...]
> +      python3 $out/src/third_party/dart/tools/generate_package_config.py
> +      python3 $out/src/third_party/dart/tools/generate_sdk_version_file.py
> +      python3 $out/src/tools/remove_stale_pyc_files.py src/tools
> +      python3 $out/src/flutter/tools/pub_get_offline.py
> +    '';
> +  };
> +in stdenvNoCC.mkDerivation rec {
> +  pname = "flutter-engine-${runtimeMode}";

seems wasteful to have separate builds for each runtimeMode

can we have one core build and multiple lightweight wrappers?
