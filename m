From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Meson: init at 0.60.2
Date: Tue, 14 Dec 2021 16:38:22 +0000
Message-ID: <150486.rc768847831@nixpkgs.nixlore.dev>
In-Reply-To: <150486.rc768266824@nixpkgs.nixlore.dev>
References: <150486@nixpkgs.nixlore.dev> <150486.rc768266824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150486#discussion_r768847831
X-GitHub-Login: jtojnar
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

Looking at other similar packages, it will likely just cause the old Meson to remain in tree forever. And maintaining the old Meson is precisely what I do not want to do. It is already hard to review the changes (need to checkout the branch and compare with meld).
