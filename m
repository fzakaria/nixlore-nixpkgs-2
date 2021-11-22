From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rlite: init at 2020-03-31
Date: Mon, 22 Nov 2021 15:39:22 +0000
Message-ID: <92241.rc754397402@nixpkgs.nixlore.dev>
In-Reply-To: <92241.patch.ac6e02d093f5@nixpkgs.nixlore.dev>
References: <92241@nixpkgs.nixlore.dev> <92241.patch.ac6e02d093f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92241#discussion_r754397402
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rlite/default.nix b/pkgs/os-specific/linux/rlite/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    ++ stdenv.lib.optionals enable-wifi [ wpa_supplicant hostapd ];
> +
> +  patches = [
> +    ./configure-remove-hardcoded-paths.patch
> +    ./strip-hardcoded-usr-install-prefix.patch
> +  ];
> +
> +  postUnpack = "patchShebangs .";

This should be postPatch. Which files exactly?
