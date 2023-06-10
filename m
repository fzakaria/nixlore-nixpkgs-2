From: "cbourjau" <cbourjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: 1.13.1 -> 1.15.1 and build on Darwin
Date: Sat, 10 Jun 2023 11:23:11 +0000
Message-ID: <226734.rc1225298785@nixpkgs.nixlore.dev>
In-Reply-To: <226734.rc1186545547@nixpkgs.nixlore.dev>
References: <226734@nixpkgs.nixlore.dev> <226734.rc1186545547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226734#discussion_r1225298785
X-GitHub-Login: cbourjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -49,11 +45,76 @@ stdenv.mkDerivation rec {
> [...]
> +    owner = "libeigen";
> +    repo = "eigen";
> +    # This commit is not part of master or any release!
> +    rev = "d10b27fe37736d2944630ecd7557cefa95cf87c9";
> +    sha256 = "sha256-Lmco0s9gIm9sIw7lCr5Iewye3RmrHEE4HLfyzRkQCm0=";
> +  };
> +
> +  gtest = fetchFromGitHub {

FYI: The PR got reverted due to problems with a version bump of the lowest supported C++ standard in `gtest`.
