From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/acme/server: generate certs with longer validity
Date: Mon, 21 Nov 2022 20:03:46 +0000
Message-ID: <202216.rc1028469616@nixpkgs.nixlore.dev>
In-Reply-To: <202216.patch.7274df353c0e@nixpkgs.nixlore.dev>
References: <202216@nixpkgs.nixlore.dev> <202216.patch.7274df353c0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202216#discussion_r1028469616
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/common/acme/server/generate-certs.nix b/nixos/tests/common/acme/server/generate-certs.nix
> @@ -10,7 +10,11 @@ let
>    domain = conf.domain;
>  in mkDerivation {
>    name = "test-certs";
> -  buildInputs = [ minica ];
> +  buildInputs = [ (minica.overrideAttrs (old: {
> +    prePatch = ''
> +      sed -i 's_NotAfter: time.Now().AddDate(2, 0, 30),_NotAfter: time.Now().AddDate(20, 0, 0),_' main.go

😆 I'd say this patch file will expire before the certs.
