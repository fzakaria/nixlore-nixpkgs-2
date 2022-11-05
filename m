From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Sat, 05 Nov 2022 21:47:50 +0000
Message-ID: <189977.rc1014730718@nixpkgs.nixlore.dev>
In-Reply-To: <189977.rc1014381126@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.rc1014381126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1014730718
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/swiftpm/default.nix b/pkgs/development/compilers/swift/swiftpm/default.nix
> @@ -0,0 +1,469 @@
> [...]
> +        fi
> +      '';
> +
> +    preConfigure = (attrs.preConfigure or "")
> +      + ''
> +        # Builds often don't set a target, and our default minimum macOS deployment
> +        # target on x86_64-darwin is too low. Harmless on non-Darwin.
> +        export MACOSX_DEPLOYMENT_TARGET=10.15.4

Swift should be able to deploy all the way back to macOS 10.9, but I believe at least SDK 10.15 is required. I'm not sure if the toolchain itself runs on older than 10.15, but this failed to compile with a lower target.

(I didn't actually test back deploys, hoping we can fix issues later as they come up.)
