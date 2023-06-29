From: "yvan-sraka" <yvan-sraka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blst: init at 0.3.10
Date: Thu, 29 Jun 2023 09:41:16 +0000
Message-ID: <220486.rc1246392539@nixpkgs.nixlore.dev>
In-Reply-To: <220486.rc1244838267@nixpkgs.nixlore.dev>
References: <220486@nixpkgs.nixlore.dev> <220486.rc1244838267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220486#discussion_r1246392539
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

AFAIU `-` is the syntax for passing non SRI-encoded hash to nix https://github.com/NixOS/nix/blob/master/src/libutil/hash.cc#L123 and `:` means SRI-encoded so `base64`. Am I right?
