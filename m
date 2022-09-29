From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] grpcio: 1.48.1 -> 1.49.1
Date: Thu, 29 Sep 2022 00:11:10 +0000
Message-ID: <193352.rc982956045@nixpkgs.nixlore.dev>
In-Reply-To: <193352.rc982898503@nixpkgs.nixlore.dev>
References: <193352@nixpkgs.nixlore.dev> <193352.rc982898503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193352#discussion_r982956045
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/abseil-cpp/202206.nix b/pkgs/development/libraries/abseil-cpp/202206.nix
> @@ -0,0 +1,36 @@
> [...]
> +    hash = "sha256-Od1FZOOWEXVQsnZBwGjDIExi6LdYtomyL0STR44SsG8=";
> +  };
> +
> +  cmakeFlags = [
> +    "-DBUILD_SHARED_LIBS=${if static then "OFF" else "ON"}"
> +  ] ++ lib.optionals (cxxStandard != null) [
> +    "-DCMAKE_CXX_STANDARD=${cxxStandard}"
> +  ];

or expose "flavors" of abseil for each cxx version. `abseil-cpp.passthru.cxx_17`.

Either way, I still feel like there's a way for `abseilConfig.cmake` to communicate the expected C++ standard
