From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-sdk-crypto-nodejs: fix build
Date: Tue, 18 Oct 2022 14:06:56 +0000
Message-ID: <196044.rc998283448@nixpkgs.nixlore.dev>
In-Reply-To: <196044.patch.fded9bcc63de@nixpkgs.nixlore.dev>
References: <196044@nixpkgs.nixlore.dev> <196044.patch.fded9bcc63de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196044#discussion_r998283448
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/matrix-sdk-crypto-nodejs/default.nix b/pkgs/development/libraries/matrix-sdk-crypto-nodejs/default.nix
> @@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
>      hash = "sha256-G2Um7vHinOuOx9U2BH14LAx+s/0Sxtlc9Nz6nPJfmU8=";
>    };
>  
> -  postPatch = ''
> +  preBuild = ''
>      cd bindings/${pname}
>    '';

Can you move this to `buildPhase` instead? Since this is a standard derivation, I don't see a good reason for having this in `preBuild`. (If you can think of one, though, let me know.)
