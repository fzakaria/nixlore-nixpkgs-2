From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeroad: fix build on aarch64-linux
Date: Wed, 12 Oct 2022 17:12:08 +0000
Message-ID: <195610.rc993715849@nixpkgs.nixlore.dev>
In-Reply-To: <195610.patch.37053d45f94e@nixpkgs.nixlore.dev>
References: <195610@nixpkgs.nixlore.dev> <195610.patch.37053d45f94e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195610#discussion_r993715849
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nvidia-texture-tools/default.nix b/pkgs/development/libraries/nvidia-texture-tools/default.nix
> @@ -26,6 +19,9 @@ stdenv.mkDerivation rec {
>      # Make a recently added pure virtual function just virtual,
>      # to keep compatibility.
>      sed -i 's/virtual void endImage() = 0;/virtual void endImage() {}/' src/nvtt/nvtt.h
> +    # remove x86_64-only libraries

Can we do this conditonally on aarch64?
