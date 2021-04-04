From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor julia 1.6
Date: Sun, 04 Apr 2021 19:48:47 +0000
Message-ID: <118483.rc606846125@nixpkgs.nixlore.dev>
In-Reply-To: <118483.patch.a454173ba522@nixpkgs.nixlore.dev>
References: <118483@nixpkgs.nixlore.dev> <118483.patch.a454173ba522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118483#discussion_r606846125
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10717,6 +10717,10 @@ in
>      inherit (darwin.apple_sdk.frameworks) CoreServices ApplicationServices;
>    };
>  
> +  julia_16 = callPackage ../development/compilers/julia/1.6.nix {
> +    inherit (darwin.apple_sdk.frameworks) CoreServices ApplicationServices;

It seems like these inputs are no longer needed in the derivation? It looks like they've been commented out so they can prob be removed here as well.
