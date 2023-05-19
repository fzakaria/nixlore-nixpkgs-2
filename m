From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-plymouth: init at unstable-2022-12-10
Date: Fri, 19 May 2023 05:29:36 +0000
Message-ID: <232651.rc1198559569@nixpkgs.nixlore.dev>
In-Reply-To: <232651.patch.7924b821f7dd@nixpkgs.nixlore.dev>
References: <232651@nixpkgs.nixlore.dev> <232651.patch.7924b821f7dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232651#discussion_r1198559569
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-plymouth/default.nix b/pkgs/data/themes/catppuccin-plymouth/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, lib, fetchFromGitHub, variant ? "macchiato" }:
> +
> +assert lib.assertMsg
> +  (lib.elem variant [ "latte" "frappe" "macchiato" "mocha" ])
> +  "Invalid variant \"${variant}\"";
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenvNoCC.mkDerivation rec {
```
Since gcc is not needed, `stdenvNoCC` is appropriate here.
