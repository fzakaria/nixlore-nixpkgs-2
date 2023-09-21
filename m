From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alice-vision: init at 3.0.0, add 3.1.0
Date: Thu, 21 Sep 2023 12:23:24 +0000
Message-ID: <256115.rc1332967377@nixpkgs.nixlore.dev>
In-Reply-To: <256115.rc1332244603@nixpkgs.nixlore.dev>
References: <256115@nixpkgs.nixlore.dev> <256115.rc1332244603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256115#discussion_r1332967377
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/alice-vision/3.0.0.nix b/pkgs/development/libraries/alice-vision/3.0.0.nix
> @@ -0,0 +1,225 @@
> [...]
> +  '';
> +
> +  # Disable warning causing compile error on certain Clang versions
> +  CXXFLAGS = lib.optionalString stdenv.cc.isClang "-Wno-c++11-narrowing";
> +
> +  cmakeFlags =
> +    let
> +      cmakeOption = name: enabled: "-D${name}:BOOL=" + (if enabled then "ON" else "OFF");

For a generic helper function, I would always mandate for setting more exact typing data if it's possible. This way, maintainers could possibly get higher quality metadata for CMake without extra effort, while getting to that point might beconsidered as too tedious at a single package scope.
