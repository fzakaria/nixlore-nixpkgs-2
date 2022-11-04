From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Fri, 04 Nov 2022 19:15:40 +0000
Message-ID: <189977.rc1014388344@nixpkgs.nixlore.dev>
In-Reply-To: <189977.patch.aae355626f80@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.patch.aae355626f80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1014388344
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/swiftpm/default.nix b/pkgs/development/compilers/swift/swiftpm/default.nix
> @@ -0,0 +1,469 @@
> [...]
> +    postPatch = ''
> +      # Only builds static libs on Linux, but this installation difference is a
> +      # hassle. Because this installation is temporary for the bootstrap, may
> +      # as well build static libs everywhere.
> +      sed -i -e '/BUILD_SHARED_LIBS/d' CMakeLists.txt
> +    '';
> +
> +    postInstall = ''

Maybe refactor this out, since it's repeated?
