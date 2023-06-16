From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: 1.13.1 -> 1.15.1 and build on Darwin
Date: Fri, 16 Jun 2023 09:01:16 +0000
Message-ID: <226734.rc1231985265@nixpkgs.nixlore.dev>
In-Reply-To: <226734.patch.6ae62cd2c872@nixpkgs.nixlore.dev>
References: <226734@nixpkgs.nixlore.dev> <226734.patch.6ae62cd2c872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226734#discussion_r1231985265
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/piper/default.nix b/pkgs/tools/audio/piper/default.nix
> @@ -28,6 +28,8 @@ stdenv.mkDerivation {
>    postPatch = ''
>      substituteInPlace CMakeLists.txt \
>        --replace "/usr/local/include/onnxruntime" "${onnxruntime}"
> +    substituteInPlace synthesize.hpp \

Maybe this is better done as a patch to better know when it breaks? Also is there an upstream patch we can fetch? Should we upstream this?
