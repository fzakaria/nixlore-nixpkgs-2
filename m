From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/step-ca: Declarative step-ca service
Date: Sun, 21 Mar 2021 00:54:10 +0000
Message-ID: <112322.rc598201481@nixpkgs.nixlore.dev>
In-Reply-To: <112322.rc598170303@nixpkgs.nixlore.dev>
References: <112322@nixpkgs.nixlore.dev> <112322.rc598170303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112322#discussion_r598201481
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/step-ca/default.nix b/pkgs/tools/security/step-ca/default.nix
> @@ -2,29 +2,43 @@
> [...]
> -  nativeBuildInputs = [ pkg-config ];
> +  nativeBuildInputs = lib.optionals hsmSupport [ pkg-config ];
>  
>    buildInputs =
> -    lib.optional stdenv.isLinux (lib.getDev pcsclite)
> -    ++ lib.optional stdenv.isDarwin PCSC;
> +    lib.optionals (hsmSupport && stdenv.isLinux) [ pcsclite ] ++
> +    lib.optionals (hsmSupport && stdenv.isDarwin) [ PCSC ];

Done
