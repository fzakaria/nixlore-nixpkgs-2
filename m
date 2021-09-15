From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.tensorflow: 2.4.2 -> 2.6.0
Date: Wed, 15 Sep 2021 00:07:18 +0000
Message-ID: <137069.rc708742489@nixpkgs.nixlore.dev>
In-Reply-To: <137069.rc705195988@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev> <137069.rc705195988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069#discussion_r708742489
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1467,6 +1467,11 @@ in {
>  
>    ckcc-protocol = callPackage ../development/python-modules/ckcc-protocol { };
>  
> +  inherit (import ../development/python-modules/clang self)

For better or worse, tensorflow 2.6.0 depends on clang v5. The currently packaged version is v11, so I didn't want to break compatibility for people already using v11.
