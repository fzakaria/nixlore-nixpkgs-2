From: "cbourjau" <cbourjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: 1.13.1 -> 1.15.1 and build on Darwin
Date: Sun, 25 Jun 2023 11:04:35 +0000
Message-ID: <226734.rc1241135688@nixpkgs.nixlore.dev>
In-Reply-To: <226734.rc1231985265@nixpkgs.nixlore.dev>
References: <226734@nixpkgs.nixlore.dev> <226734.rc1231985265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226734#discussion_r1241135688
X-GitHub-Login: cbourjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/piper/default.nix b/pkgs/tools/audio/piper/default.nix
> @@ -28,6 +28,8 @@ stdenv.mkDerivation {
>    postPatch = ''
>      substituteInPlace CMakeLists.txt \
>        --replace "/usr/local/include/onnxruntime" "${onnxruntime}"
> +    substituteInPlace synthesize.hpp \

There is a new `piper` release that addresses the issue. I added an explicit patch for now rather than updating piper. Is that ok?
