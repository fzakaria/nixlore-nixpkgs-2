From: "tashian" <tashian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/step-ca: Declarative step-ca service
Date: Wed, 17 Feb 2021 19:16:12 +0000
Message-ID: <112322.rc577877816@nixpkgs.nixlore.dev>
In-Reply-To: <112322.rc576970803@nixpkgs.nixlore.dev>
References: <112322@nixpkgs.nixlore.dev> <112322.rc576970803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112322#discussion_r577877816
X-GitHub-Login: tashian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/step-ca/default.nix b/pkgs/tools/security/step-ca/default.nix
> @@ -2,30 +2,39 @@
> [...]
>  
> -  vendorSha256 = "0w0phyqymcg2h2jjasxmkf4ryn4y1bqahcy94rs738cqr5ifyfbg";
> +  vendorSha256 = "WDZhXxS7gqgmnZiafnJhw66EbhjPfL9AHvo3OtJI1D4=";
>  
>    nativeBuildInputs = [ pkg-config ];
>  
>    buildInputs =
>      lib.optional stdenv.isLinux (lib.getDev pcsclite)

@mohe2015 In short, we'll see! We've had a lot of customers who need it for commercial use, mostly because they need FIPS 140 or other security compliance. Not sure how popular PKCS11 will be in open source. We got a lot of traction in the homelab community around our experimental YubiKey PIV support, when we posted our [Tiny CA tutorial](https://smallstep.com/blog/build-a-tiny-ca-with-raspberry-pi-yubikey/) in December.
