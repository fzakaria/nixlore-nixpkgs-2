From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Thu, 16 Nov 2023 21:58:56 +0000
Message-ID: <108063.rc1396402590@nixpkgs.nixlore.dev>
In-Reply-To: <108063.rc1367409461@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev> <108063.rc1367409461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#discussion_r1396402590
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixpkgs-manual-mmdoc-watch/default.nix b/pkgs/tools/nix/nixpkgs-manual-mmdoc-watch/default.nix
> @@ -0,0 +1,19 @@
> +{ writeScriptBin, python3, entr } :
> +let
> +  np-build = writeScriptBin "np-build" ''
> +    nix build .#nixpkgs-manual-mmdoc -L

Also, due to lazy trees not yet existing, this is plain slower than `nix build -f  . nixpkgs-manual-mmdoc` (if we *are* using experimental syntax) or indeed `nix-build -A nixpkgs-manual-mmdoc`.
