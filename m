From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pcscd: allow use without polkit
Date: Wed, 21 Sep 2022 12:53:24 +0000
Message-ID: <189718.rc976468942@nixpkgs.nixlore.dev>
In-Reply-To: <189718.patch.c90b6a859bba@nixpkgs.nixlore.dev>
References: <189718@nixpkgs.nixlore.dev> <189718.patch.c90b6a859bba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189718#discussion_r976468942
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9917,6 +9917,11 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) IOKit;
>    };
>  
> +  pcscliteWithPolkit = pcsclite.override {

I'm not a fan of adding new top level names like this, but I don't know a simpler solution.
Ideally pcscd should detect/use polkit at runtime, but it doesn't, so we should provide both variants.
