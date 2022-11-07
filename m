From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Mon, 07 Nov 2022 11:47:29 +0000
Message-ID: <189977.rc1015327115@nixpkgs.nixlore.dev>
In-Reply-To: <189977.rc1014374613@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.rc1014374613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1015327115
X-GitHub-Login: toonn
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

Why would a run-time dependency of a tool need to be a build input to a dependent? Shouldn't run-time dependencies always be part of a tool's closure anyway?
