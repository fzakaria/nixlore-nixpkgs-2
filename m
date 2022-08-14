From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: init at 1.12.1 (resurrected)
Date: Sun, 14 Aug 2022 18:54:55 +0000
Message-ID: <186643.rc945329470@nixpkgs.nixlore.dev>
In-Reply-To: <186643.patch.9a01999289ca@nixpkgs.nixlore.dev>
References: <186643@nixpkgs.nixlore.dev> <186643.patch.9a01999289ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186643#discussion_r945329470
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +, nlohmann_json
> +, boost
> +, oneDNN
> +, gtest
> +}:
> +
> +let
> +  abseil = fetchurl {

Could you add a comment explaining this is kept in sync with an upstream CMake file, and patched in `postPatch`?

Just so it's a bit more clear we might need to check the version of this when updating the package in the future, since it's `url` attribute is directly referenced in the source code.
