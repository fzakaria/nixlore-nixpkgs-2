From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] argotlunar: init at 2.1.0
Date: Mon, 31 Jul 2023 00:10:03 +0000
Message-ID: <246251.rc1278642672@nixpkgs.nixlore.dev>
In-Reply-To: <246251.patch.357bb3159cf4@nixpkgs.nixlore.dev>
References: <246251@nixpkgs.nixlore.dev> <246251.patch.357bb3159cf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246251#discussion_r1278642672
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/argotlunar/default.nix b/pkgs/applications/audio/argotlunar/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +pkgs.stdenv.mkDerivation rec {
> +  pname = "argotlunar";
> +  version = "2.1.0";
> +
> +  src = pkgs.fetchgit {
> +    url = "https://github.com/mourednik/argotlunar";
> +    rev = "1527d5dd753a7af32600ac677337469bbf1d40cd";
> +    sha256 = "sha256-U20ZUFrck/Y3GwqEnPZewnUN1YIFucgNsJJTMtWY3wE=";

Prefer `hash = ...` to `sha256 = ...`. Both currently work, but the former will make it easier if the algorithm ever needs to change.
