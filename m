From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utf8cpp: init at 3.1.1
Date: Mon, 01 Jun 2020 12:28:03 +0000
Message-ID: <89276.rc433204697@nixpkgs.nixlore.dev>
In-Reply-To: <89276.patch.f6e102fc63d5@nixpkgs.nixlore.dev>
References: <89276@nixpkgs.nixlore.dev> <89276.patch.f6e102fc63d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89276#discussion_r433204697
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/utf8cpp/default.nix b/pkgs/development/libraries/utf8cpp/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=None"
> +    "-DCMAKE_INSTALL_LIBDIR=lib"
> +    "-DUTF8_TESTS=OFF"
> +  ];
> +
> +  enableParallelBuilding = true;

This isn't required, nix figures this out automatically. From the nixpkgs manual:
`Unless set to false, some build systems with good support for parallel building including cmake, meson, and qmake will set it to true.`
