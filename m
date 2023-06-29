From: "yvan-sraka" <yvan-sraka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blst: init at 0.3.10
Date: Thu, 29 Jun 2023 09:01:38 +0000
Message-ID: <220486.rc1246343834@nixpkgs.nixlore.dev>
In-Reply-To: <220486.rc1244838267@nixpkgs.nixlore.dev>
References: <220486@nixpkgs.nixlore.dev> <220486.rc1244838267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220486#discussion_r1246343834
X-GitHub-Login: yvan-sraka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/blst/default.nix b/pkgs/development/libraries/blst/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +stdenv.mkDerivation ( finalAttrs: {
> +  name = "blst-0.3.10";
> +
> +  src = fetchFromGitHub {
> +    owner = "supranational";
> +    repo = "blst";
> +    rev = "03b5124029979755c752eec45f3c29674b558446";
> +    hash = "01m28xxmm1x7riwyax7v9rycwl5isi06h2b2hl4gxnnylkayisn5";

`nix build blst` isn't the right way of triggering the evaluation of the derivation … but the technic that mentioned @drupol to obtain the hash: TOFU ([Trust on first use](https://en.wikipedia.org/wiki/Trust_on_first_use)) as _“Trust the hash of a source for the first time when you fetch it, and fix it in the nix expression”_ is the right way of obtaining an SRI hash without bothering about understanding its format! Just use an empty string and iterate from the error! 😄
