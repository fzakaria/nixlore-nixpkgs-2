From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urbit: remove old urbit; init at 1.20
Date: Mon, 20 Feb 2023 17:00:53 +0000
Message-ID: <216731.rc1112185137@nixpkgs.nixlore.dev>
In-Reply-To: <216731.r1306128526@nixpkgs.nixlore.dev>
References: <216731@nixpkgs.nixlore.dev> <216731.r1306128526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216731#discussion_r1112185137
X-GitHub-Login: ryantm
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

It isn't a deal-breaker, but ideally, the we want to build stuff from source for multiple reasons:

1. we can support patching at the packaging and user levels.
2. it creates a software supply chain that is more easily inspected

I'm not super familiar with building bazel packages in Nix, so I'm not sure how much work will be required to make it happen.
