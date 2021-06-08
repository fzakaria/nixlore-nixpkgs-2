From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] reason: ppxlib migration
Date: Tue, 08 Jun 2021 21:07:46 +0000
Message-ID: <126066.rc647794248@nixpkgs.nixlore.dev>
In-Reply-To: <126066.rc646612503@nixpkgs.nixlore.dev>
References: <126066@nixpkgs.nixlore.dev> <126066.rc646612503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126066#discussion_r647794248
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/reason/default.nix b/pkgs/development/compilers/reason/default.nix
> @@ -13,11 +13,27 @@ stdenv.mkDerivation rec {
> [...]
> +    menhir
> +  ];
> +
> +  propagatedBuildInputs = [
> +    menhirLib
> +    merlin-extend
> +    ppxlib
> +  ];

Well, don’t add `result` if you believe it’s not necessary.
