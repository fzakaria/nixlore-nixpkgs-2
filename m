From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] spidermonkey: update to 102 and fix build under macOS
Date: Mon, 04 Jul 2022 20:12:04 +0000
Message-ID: <179822.rc913251983@nixpkgs.nixlore.dev>
In-Reply-To: <179822.patch.78c990c41186@nixpkgs.nixlore.dev>
References: <179822@nixpkgs.nixlore.dev> <179822.patch.78c990c41186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179822#discussion_r913251983
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
> @@ -55,6 +61,24 @@ stdenv.mkDerivation rec {
>      zlib
>    ];
>  
> +  patches = lib.optional (lib.versionOlder version "91") [

The 78 expression had an ordering of attributes `patches` just after `src`, which is slightly more common, see https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-ordering.md. It might be nice to preserve it.
