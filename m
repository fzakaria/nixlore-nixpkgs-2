From: "tashian" <tashian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/step-ca: Declarative step-ca service
Date: Tue, 16 Feb 2021 21:37:49 +0000
Message-ID: <112322.rc577155202@nixpkgs.nixlore.dev>
In-Reply-To: <112322.rc576970803@nixpkgs.nixlore.dev>
References: <112322@nixpkgs.nixlore.dev> <112322.rc576970803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112322#discussion_r577155202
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

Do you have an older build? Just to be clear, we're releasing a new version of `step-ca` in the next 24-48 hours that will run `make test` and will build without requiring `pcsclite`. 

So, I think this is really a matter of whether you want the nixOS package to have YubiKey support or not. The default `make` builds a non-CGO (non-YubiKey supporting) `step-ca` binary.
