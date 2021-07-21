From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] moonraker: init at unstable-2021-07-18, nixos/moonraker: init
Date: Wed, 21 Jul 2021 01:47:43 +0000
Message-ID: <130617.rc673602103@nixpkgs.nixlore.dev>
In-Reply-To: <130617.rc673177353@nixpkgs.nixlore.dev>
References: <130617@nixpkgs.nixlore.dev> <130617.rc673177353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130617#discussion_r673602103
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/streaming-form-data/default.nix b/pkgs/development/python-modules/streaming-form-data/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    sha256 = "1wnak8gwkc42ihgf0g9r7r858hxbqav2xdgqa8azid8v2ff6iq4d";
> +  };
> +
> +  nativeBuildInputs = [ cython ];
> +
> +  propagatedBuildInputs = [ requests-toolbelt ];
> +
> +  checkInputs = [ mypy numpy pytest ];

pytestCheckHook doesn't seem to be able to use the correct path to the library, leading to module not found errors.
