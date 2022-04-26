From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] segyio: init at 1.9.9
Date: Tue, 26 Apr 2022 15:25:13 +0000
Message-ID: <170113.rc858857442@nixpkgs.nixlore.dev>
In-Reply-To: <170113.rc858806899@nixpkgs.nixlore.dev>
References: <170113@nixpkgs.nixlore.dev> <170113.rc858806899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170113#discussion_r858857442
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/segyio/default.nix b/pkgs/development/python-modules/segyio/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  version = "1.9.9";
> +
> +  postPatch = ''
> +    # Removing unecessary build dependency
> +    substituteInPlace python/setup.py --replace "'pytest-runner'," ""
> +
> +    # Fixing bug: This MINSIGSTKSZ is nowhere to be found inside the code base, so I removed this expression
> +    substituteInPlace external/catch2/catch/catch.hpp --replace "32768 >= MINSIGSTKSZ ? 32768 : MINSIGSTKSZ" "32768"

Oh I think I'll just open a PR, the guys behind segyio are from equinor, an oil company, I don't think I'll be able to easily contact them. Thx for looking into it!
