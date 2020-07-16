From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry: 1.1.0 -> 2020-07-17
Date: Thu, 16 Jul 2020 02:50:22 +0000
Message-ID: <93196.rc455478056@nixpkgs.nixlore.dev>
In-Reply-To: <93196.patch.88613862a589@nixpkgs.nixlore.dev>
References: <93196@nixpkgs.nixlore.dev> <93196.patch.88613862a589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93196#discussion_r455478056
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
> @@ -35,29 +36,29 @@ let
> [...]
>    pname = "pinentry";
> -  version = "1.1.0";
> +  version = "ae584040d14a4d7d6eed8be77844126130ef0118";
>  
> -  src = fetchurl {
> -    url = "mirror://gnupg/pinentry/${pname}-${version}.tar.bz2";
> -    sha256 = "0w35ypl960pczg5kp6km3dyr000m1hf0vpwwlh72jjkjza36c1v8";
> +  src = builtins.fetchGit {

At the moment, fixed-output derivations are still required so you need to use `fetchgit` with `sha256`.
