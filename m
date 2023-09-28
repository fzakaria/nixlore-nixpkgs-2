From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups: enable tests & add some key reverse-dependencies to `passthru.tests`
Date: Thu, 28 Sep 2023 23:22:34 +0000
Message-ID: <235748.rc1340745692@nixpkgs.nixlore.dev>
In-Reply-To: <235748.patch.6733e1380ffe@nixpkgs.nixlore.dev>
References: <235748@nixpkgs.nixlore.dev> <235748.patch.6733e1380ffe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235748#discussion_r1340745692
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/default.nix b/pkgs/misc/cups/default.nix
> @@ -141,8 +151,26 @@ stdenv.mkDerivation rec {
> [...]
> +    hostname
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    iconv
> +  ];
> +  preCheck = ''
> +    export CUPS_TESTBASE=$(mktemp -d)
> +  '';
> +

passthru should be placed just above meta
