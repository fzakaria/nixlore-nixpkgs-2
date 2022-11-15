From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Tue, 15 Nov 2022 13:50:42 +0000
Message-ID: <189977.rc1022810978@nixpkgs.nixlore.dev>
In-Reply-To: <189977.rc1014374613@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.rc1014374613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1022810978
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/swiftpm/default.nix b/pkgs/development/compilers/swift/swiftpm/default.nix
> @@ -0,0 +1,469 @@
> [...]
> +      owner = "apple";
> +      repo = "swift-package-manager";
> +      rev = "swift-${version}-RELEASE";
> +      hash = "sha256-MZah+/XfeK46YamxwuE3Kiv+u5bj7VmjEh6ztDF+0j4=";
> +    };
> +    nativeBuildInputs = [ makeWrapper ];
> +    # Required at run-time for the host platform to build package manifests.
> +    propagatedBuildInputs = [ Foundation ];

Foundation needs to be a nativeBuildInput of a package using swiftpm, because swiftpm performs a build step for `Package.swift` targeting the build platform. Having it the closure is not enough because only buildInputs are processed by setup hooks, which add the necessary search paths to compiler flags.
