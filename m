From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] linuxPackages.trelay: init at 22.03.5
Date: Sat, 15 Jul 2023 14:40:34 +0000
Message-ID: <243569.rc1264447411@nixpkgs.nixlore.dev>
In-Reply-To: <243569.patch.8811500a671c@nixpkgs.nixlore.dev>
References: <243569@nixpkgs.nixlore.dev> <243569.patch.8811500a671c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243569#discussion_r1264447411
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/trelay/default.nix b/pkgs/os-specific/linux/trelay/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "trelay";
> +  version = "${v}-${kernel.version}";
> +
> +  src = fetchFromGitHub {
> +    owner = "openwrt";
> +    repo = "openwrt";
> +    rev = "v${v}";

```suggestion
{ stdenv, lib, fetchFromGitHub, kernel, kmod }:
let
  version = "22.03.5";
in
stdenv.mkDerivation {
  name = "trelay";
  version = "${version}-${kernel.version}";

  src = fetchFromGitHub {
    owner = "openwrt";
    repo = "openwrt";
    rev = "v${version}";
```
we should use sparseCheckout to not download the entire repo
