From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ida-free: init at 8.2.230124
Date: Thu, 29 Jun 2023 13:34:31 +0000
Message-ID: <217753.rc1246630776@nixpkgs.nixlore.dev>
In-Reply-To: <217753.patch.dc39c67665c0@nixpkgs.nixlore.dev>
References: <217753@nixpkgs.nixlore.dev> <217753.patch.dc39c67665c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217753#discussion_r1246630776
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/ida-free/default.nix b/pkgs/development/tools/analysis/ida-free/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +in
> +
> +stdenv.mkDerivation rec {
> +  pname = "ida-free";
> +  version = "8.2.230124";
> +
> +  src = fetchurl {
> +    inherit (srcs.${stdenv.system}) url sha256;

this needs a fallback ``or`` or otherwise eval on other platforms breaks
