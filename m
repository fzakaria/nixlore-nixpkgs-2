From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alice-vision: init at 3.0.0, add 3.1.0
Date: Fri, 07 Jun 2024 23:09:58 +0000
Message-ID: <256115.rc1631771396@nixpkgs.nixlore.dev>
In-Reply-To: <256115.rc1332244603@nixpkgs.nixlore.dev>
References: <256115@nixpkgs.nixlore.dev> <256115.rc1332244603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256115#discussion_r1631771396
X-GitHub-Login: SomeoneSerge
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

Ez, `lib.cmakeBool name value`


EDIT: Oh, I see, they rolled their own custom stuff that doesn't allow TRUE/FALSE...
