From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Do a number of no-op cleanups for cross and darwin
Date: Tue, 04 May 2021 05:57:47 +0000
Message-ID: <121654.rc625525287@nixpkgs.nixlore.dev>
In-Reply-To: <121654.patch.470640e7fe53@nixpkgs.nixlore.dev>
References: <121654@nixpkgs.nixlore.dev> <121654.patch.470640e7fe53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121654#discussion_r625525287
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
> @@ -1,27 +1,44 @@
> [...]
> +
> +  apple_sdk = pkgs.callPackage ../os-specific/darwin/apple-sdk {
> +    inherit (buildPackages.darwin) print-reexports;
> +    inherit (self) darwin-stubs;
>    };
> +in
> +
> +apple_sdk.frameworks // impure-cmds // apple-source-releases // {

Including the frameworks at the top level is the biggest extra change. I could avoid this, but only at the cost of inling `lib.makeScopeWithSplicing` or making a new version with an extra parameter that was only used once.
