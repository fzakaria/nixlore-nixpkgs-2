From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Fri, 04 Nov 2022 19:05:37 +0000
Message-ID: <189977.rc1014378139@nixpkgs.nixlore.dev>
In-Reply-To: <189977.patch.aae355626f80@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.patch.aae355626f80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1014378139
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/swiftpm/default.nix b/pkgs/development/compilers/swift/swiftpm/default.nix
> @@ -0,0 +1,469 @@
> [...]
> +      ++ lib.optionals stdenv.isDarwin [ DarwinTools ];
> +
> +    buildInputs = (attrs.buildInputs or [ ])
> +      ++ [ Foundation ];
> +
> +    postPatch = (attrs.postPatch or "")
> +      + lib.optionalString stdenv.isDarwin ''
> +        # On Darwin only, Swift uses arm64 as cpu arch.

This comes up often. Could this maybe be dealt with in a Swift wrapper?
