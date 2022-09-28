From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] grpcio: 1.48.1 -> 1.49.1
Date: Wed, 28 Sep 2022 22:03:40 +0000
Message-ID: <193352.rc982898503@nixpkgs.nixlore.dev>
In-Reply-To: <193352.patch.7399b9f0cf95@nixpkgs.nixlore.dev>
References: <193352@nixpkgs.nixlore.dev> <193352.patch.7399b9f0cf95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193352#discussion_r982898503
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

I understand this was carried over from the previous abseil expression. But, I'm not sure how I feel about this, it should probably be the responsibility of upstream to determine what C++ standard they require.
