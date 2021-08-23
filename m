From: "lionello" <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dmd D compiler update
Date: Mon, 23 Aug 2021 14:58:53 +0000
Message-ID: <127932.rc694052350@nixpkgs.nixlore.dev>
In-Reply-To: <127932.rc681925798@nixpkgs.nixlore.dev>
References: <127932@nixpkgs.nixlore.dev> <127932.rc681925798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127932#discussion_r694052350
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4066,7 +4066,19 @@ in
> [...]
> +  dmd_2_95 = callPackage ../development/compilers/dmd
> +  { version = "2.095.1";
> +    inherit (darwin.apple_sdk.frameworks) Foundation;
> +  };
> +  dmd_2_96 = callPackage ../development/compilers/dmd
> +  { version = "2.096.1";
> +    inherit (darwin.apple_sdk.frameworks) Foundation;
> +  };

FWIW, I tend to agree with the others that nixpkgs should stick to a single version (at least, per major version). We should still try to make it as easy as possible for overlays/overrides to plug in custom versions (possibly browsing the GIT history to find the correct version-hash pairs.)
