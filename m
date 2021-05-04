From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Do a number of no-op cleanups for cross and darwin
Date: Tue, 04 May 2021 12:56:23 +0000
Message-ID: <121654.rc625756829@nixpkgs.nixlore.dev>
In-Reply-To: <121654.rc625525287@nixpkgs.nixlore.dev>
References: <121654@nixpkgs.nixlore.dev> <121654.rc625525287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121654#discussion_r625756829
X-GitHub-Login: sternenseemann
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

Shouldn't we refactor this globally then? Having the same attribute exposed top-level and in a subset is always a nightmare since you need to override both in an overlay to catch all dependencies onto it.

I think we need to do one thing or the other, or we'll regret it.
