From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldid: init at 2.1.5
Date: Fri, 25 Nov 2022 17:26:36 +0000
Message-ID: <195467.rc1032619266@nixpkgs.nixlore.dev>
In-Reply-To: <195467.rc1032601603@nixpkgs.nixlore.dev>
References: <195467@nixpkgs.nixlore.dev> <195467.rc1032601603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195467#discussion_r1032619266
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ldid/default.nix b/pkgs/development/tools/ldid/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    "-lxml2"
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    "-framework CoreFoundation"
> +    "-framework Security"
> +  ];
> +
> +  cc = if stdenv.cc.isClang then "clang" else "gcc";
> +  cxx = if stdenv.cc.isClang then "clang++" else "g++";

Using `cc` and `c++` now.
