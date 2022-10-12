From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeroad: fix build on aarch64-linux
Date: Wed, 12 Oct 2022 18:03:11 +0000
Message-ID: <195610.rc993758032@nixpkgs.nixlore.dev>
In-Reply-To: <195610.rc993715849@nixpkgs.nixlore.dev>
References: <195610@nixpkgs.nixlore.dev> <195610.rc993715849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195610#discussion_r993758032
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nvidia-texture-tools/default.nix b/pkgs/development/libraries/nvidia-texture-tools/default.nix
> @@ -26,6 +19,9 @@ stdenv.mkDerivation rec {
>      # Make a recently added pure virtual function just virtual,
>      # to keep compatibility.
>      sed -i 's/virtual void endImage() = 0;/virtual void endImage() {}/' src/nvtt/nvtt.h
> +    # remove x86_64-only libraries

Conditional paching can be quite error prone, so I'd be reluctant to do it, unless it breaks other platforms.
