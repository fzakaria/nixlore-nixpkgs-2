From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golden-cheetah: add AppImage derivation
Date: Fri, 13 Jan 2023 17:32:21 +0000
Message-ID: <207081.rc1069748356@nixpkgs.nixlore.dev>
In-Reply-To: <207081.rc1060988228@nixpkgs.nixlore.dev>
References: <207081@nixpkgs.nixlore.dev> <207081.rc1060988228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207081#discussion_r1069748356
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -37917,7 +37917,11 @@ with pkgs;
> [...]
>    };
>  
> -  golden-cheetah = libsForQt5.callPackage ../applications/misc/golden-cheetah {};
> +  golden-cheetah = golden-cheetah-source;
> +
> +  golden-cheetah-source = libsForQt5.callPackage ../applications/misc/golden-cheetah {};
> +
> +  golden-cheetah-app = callPackage ../applications/misc/golden-cheetah-app {};

The reason I decided on two different derivation was the source. The original is build by us from source, the new one is an AppImage where one has to trust the binaries. 
There is also e.g. `firefox-bin` and `firefox` which has a similar case. 

Are we sure we should remove the source package?
