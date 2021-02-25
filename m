From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zs-apc-spdu-ctl: init at 0.0.2
Date: Thu, 25 Feb 2021 11:10:35 +0000
Message-ID: <114283.rc582746750@nixpkgs.nixlore.dev>
In-Reply-To: <114283.patch.d39fa1f503ca@nixpkgs.nixlore.dev>
References: <114283@nixpkgs.nixlore.dev> <114283.patch.d39fa1f503ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114283#discussion_r582746750
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libowlevelzs/default.nix b/pkgs/development/libraries/libowlevelzs/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    sha256 = "49892b9ccd0943c23dc5af842f929ce9467ea50abd6a0e985f506464e8e8bfe0";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  postPatch = ''
> +    patchShebangs config_relink.sh
> +    sed -i -e "s/cstdint/stdint.h/g" src/hash.hpp

Please use substituteInPlace.
