From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix for darwin build.
Date: Tue, 08 Nov 2022 20:37:36 +0000
Message-ID: <200145.rc1017090158@nixpkgs.nixlore.dev>
In-Reply-To: <200145.rc1017072922@nixpkgs.nixlore.dev>
References: <200145@nixpkgs.nixlore.dev> <200145.rc1017072922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200145#discussion_r1017090158
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/uhdm/default.nix b/pkgs/applications/science/logic/uhdm/default.nix
> @@ -3,26 +3,41 @@
> [...]
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/chipsalliance/UHDM/commit/ad60fdb65a7c49fdc8ee3fffdca791f9364af4f5.patch";
> +      sha256 = "sha256-IkwnepWWmBychJ0mu+kaddUEc9jkldIRq+GyJkhrO8A=";
> +      name = "allow-local-gtest.patch";
> +    })
> +  ];
> +

This provides the ability to use googletest on the system itself (so that we can use `-DUHDM_USΕ_HOST_GTEST` in the cmake options).
It prevents using the googletest that otherwise comes as submodule of third_party/.

It can be removed with the next tagged version of this project.
