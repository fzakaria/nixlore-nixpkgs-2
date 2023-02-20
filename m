From: "matthew-levan" <matthew-levan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urbit: remove old urbit; init at 1.20
Date: Mon, 20 Feb 2023 19:21:14 +0000
Message-ID: <216731.rc1112270292@nixpkgs.nixlore.dev>
In-Reply-To: <216731.rc1112185137@nixpkgs.nixlore.dev>
References: <216731@nixpkgs.nixlore.dev> <216731.rc1112185137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216731#discussion_r1112270292
X-GitHub-Login: matthew-levan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vere/default.nix b/pkgs/misc/vere/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    url = "https://github.com/urbit/vere/releases/download/vere-v${version}/${platform}.tgz";
> +    sha256 = {
> +      x86_64-linux = "sha256-nBIpf9akK4cXnR5y5Fcl1g7/FxL8BU/CH/WHGhYuP74=";
> +      aarch64-linux = "sha256-ERSYXNh/vmAKr4PNonOxTm5/FRLNDWwHSHM6fIeY4Nc=";
> +      x86_64-darwin = "sha256-Kk9hNzyWngnyqlyQ9hILFM81WVw1ZYimMj4K3ENtifE=";
> +      aarch64-darwin = "sha256-i3ixj04J/fcb396ncINLF8eYw1mpFCYeIM3f74K6tqY=";
> +    }.${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}");
> +  };

Awesome, thanks! Yes, I agree w.r.t. building from source-- I tried my best last week to get our `bazel` commands working within `nix` but failed and had to switch to another project after half a day. Seeing how `buildBazelPackage` was used in other derivations helped, but ultimately I wasn't able to configure a working derivation to build `urbit` from source. For getting a working derivation released sooner rather than later, I hope using the binaries suffices for now. I'd be happy to work on getting a proper build-from-source derivation working in the future, though.

Also, thanks for the `updateScript` suggestion-- I just pushed one.
