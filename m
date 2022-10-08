From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pcscd: allow use without polkit
Date: Sat, 08 Oct 2022 08:06:22 +0000
Message-ID: <189718.rc990608755@nixpkgs.nixlore.dev>
In-Reply-To: <189718.rc989892566@nixpkgs.nixlore.dev>
References: <189718@nixpkgs.nixlore.dev> <189718.rc989892566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189718#discussion_r990608755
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
> +    pname = "pcsclite-with-polkit";
> +    polkitSupport = true;
> +  };

I think it's better to do it from all-packages.nix so one can easily see the name has changed.
