From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.pyxbe: init at 0.0.2, python3Packages.angr: init at 9.0.5739
Date: Mon, 05 Apr 2021 20:55:43 +0000
Message-ID: <112434.rc607328422@nixpkgs.nixlore.dev>
In-Reply-To: <112434.patch.5ba1edf6c8aa@nixpkgs.nixlore.dev>
References: <112434@nixpkgs.nixlore.dev> <112434.patch.5ba1edf6c8aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112434#discussion_r607328422
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/angr/default.nix b/pkgs/development/python-modules/angr/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    rpyc
> +    sortedcontainers
> +    unicorn
> +  ];
> +
> +  # Version identifier doesn't match
> +  postPatch = ''
> +    substituteInPlace setup.py --replace "unicorn==1.0.2rc4" "unicorn~=1.0.2"

Integration of `unicorn` within `angr` is a WIP.
`unicorn` at version `1.0.2rc4` is known to be working, and other versions are known to break it (`1.0.2rc5`, `1.0.2rc6` and `1.0.2` break angr - as per the developpers I asked).
This is why it is pinned to this specific version in their `setup.py`.
