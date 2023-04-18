From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefoxpwa: init at 2.7.3
Date: Tue, 18 Apr 2023 15:03:14 +0000
Message-ID: <215905.rc1170177003@nixpkgs.nixlore.dev>
In-Reply-To: <215905.patch.451bb2173aa3@nixpkgs.nixlore.dev>
References: <215905@nixpkgs.nixlore.dev> <215905.patch.451bb2173aa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215905#discussion_r1170177003
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/firefoxpwa/default.nix b/pkgs/tools/networking/firefoxpwa/default.nix
> @@ -25,9 +26,16 @@ let
>      pname = "${pname}-unwrapped";
>  
>      src = "${source}/${dir}";
> -    cargoSha256 = "sha256-G8CxvANwjh8rCuBtQbO0UseQTg40EL0eqW7GG/XTpOg=";
> +    cargoLock = {
> +      lockFile = "${unwrapped.src}/Cargo.lock";

I think this triggers IFD which is not allowed
