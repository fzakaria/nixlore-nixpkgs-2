From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Meson: init at 0.60.2
Date: Tue, 14 Dec 2021 15:46:12 +0000
Message-ID: <150486.rc768797736@nixpkgs.nixlore.dev>
In-Reply-To: <150486.rc768266824@nixpkgs.nixlore.dev>
References: <150486@nixpkgs.nixlore.dev> <150486.rc768266824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150486#discussion_r768797736
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3366,7 +3366,9 @@ with pkgs;
>  
>    merriweather-sans = callPackage ../data/fonts/merriweather-sans { };
>  
> -  meson = callPackage ../development/tools/build-managers/meson { };
> +  meson = meson_0_57;
> +  meson_0_57 = callPackage ../development/tools/build-managers/meson/0.57 { };

I think it smooths the transition.

When we start some sprintable in the near future, we will find some packages that depend on the older Meson; so, maintaining a `meson_0_57` attribute can be used on these cases as a safe fallback in this transition.
