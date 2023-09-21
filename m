From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alice-vision: init at 3.0.0, add 3.1.0
Date: Thu, 21 Sep 2023 00:27:17 +0000
Message-ID: <256115.rc1332306042@nixpkgs.nixlore.dev>
In-Reply-To: <256115.rc1332244603@nixpkgs.nixlore.dev>
References: <256115@nixpkgs.nixlore.dev> <256115.rc1332244603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256115#discussion_r1332306042
X-GitHub-Login: AndersonTorres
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

This is because I am writing a helper function for CMake:

https://github.com/NixOS/nixpkgs/pull/256418
