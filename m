From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/step-ca: Declarative step-ca service
Date: Mon, 22 Feb 2021 14:14:39 +0000
Message-ID: <112322.rc580280785@nixpkgs.nixlore.dev>
In-Reply-To: <112322.rc579897832@nixpkgs.nixlore.dev>
References: <112322@nixpkgs.nixlore.dev> <112322.rc579897832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112322#discussion_r580280785
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/step-ca/default.nix b/pkgs/tools/security/step-ca/default.nix
> @@ -2,29 +2,43 @@
> [...]
> +  nativeBuildInputs = lib.optional hsmSupport pkg-config;
>  
> -  buildInputs =
> -    lib.optional stdenv.isLinux (lib.getDev pcsclite)
> -    ++ lib.optional stdenv.isDarwin PCSC;
> +  buildInputs = lib.optional hsmSupport
> +    (lib.optional stdenv.isLinux (lib.getDev pcsclite)
> +      ++ lib.optional stdenv.isDarwin PCSC);

I fixed it. Traded some minimal duplication for easier readability. I hope this is fine.

I think it would have failed for darwin. Thanks for noticing (indirectly).
