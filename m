From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dmd D compiler update
Date: Tue, 17 Aug 2021 18:36:01 +0000
Message-ID: <127932.rc690625633@nixpkgs.nixlore.dev>
In-Reply-To: <127932.rc681925798@nixpkgs.nixlore.dev>
References: <127932@nixpkgs.nixlore.dev> <127932.rc681925798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127932#discussion_r690625633
X-GitHub-Login: veprbl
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

Nixpkgs is not the best place to have multiple versions that you can reliably refer to in your projects. Unused packages can be removed at any time, or a specific version that you may need may not be available. If you really want a specific version, a local override could work better for you.
