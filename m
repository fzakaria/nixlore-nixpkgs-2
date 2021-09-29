From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rar: init at 6.0.2
Date: Wed, 29 Sep 2021 09:38:30 +0000
Message-ID: <139829.rc718334672@nixpkgs.nixlore.dev>
In-Reply-To: <139829.rc718111666@nixpkgs.nixlore.dev>
References: <139829@nixpkgs.nixlore.dev> <139829.rc718111666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139829#discussion_r718334672
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/rar/default.nix b/pkgs/tools/archivers/rar/default.nix
> @@ -0,0 +1,44 @@
> +{ lib, stdenv, fetchurl, autoPatchelfHook }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "rar";
> +  version = "6.0.2";
> +
> +  src = fetchurl {
> +    url = "https://www.rarlab.com/rar/rarlinux-x64-${version}.tar.gz";

[i686-linux is tier 3](https://github.com/NixOS/rfcs/blob/master/rfcs/0046-platform-support-tiers.md#tier-3-1). If you add --argstr system i686-linux, you should be able to test it on x86_64 Linux. (on flakes, use `legacyPackages.i686-linux`) Please give it a try.
