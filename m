From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qv2ray: Init at 2.6.3
Date: Mon, 01 Jun 2020 18:14:51 +0000
Message-ID: <89322.rc433404477@nixpkgs.nixlore.dev>
In-Reply-To: <89322.patch.7489594a0707@nixpkgs.nixlore.dev>
References: <89322@nixpkgs.nixlore.dev> <89322.patch.7489594a0707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89322#discussion_r433404477
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/qv2ray/default.nix b/pkgs/applications/networking/qv2ray/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    clang
> +    qt5.qmake 
> +    qt5.qttools
> +    protobuf
> +    grpc
> +    pkgconfig
> +    c-ares
> +    abseil-cpp

libraries like abseil-cpp (those which contain code that is embedded in the resulting binaries) are supposed to go to `buildInputs`.
(as opposed to build tools which are executed during the build, like cmake, which you correctly placed in `nativeBuildInputs`. )

If unsure, you can try to build with `strictDeps  = true`, and it should fail to build if you made a mistake.
