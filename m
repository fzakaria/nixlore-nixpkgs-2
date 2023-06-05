From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixStatic: Fix darwin.
Date: Mon, 05 Jun 2023 08:30:58 +0000
Message-ID: <235990.rc1217718655@nixpkgs.nixlore.dev>
In-Reply-To: <235990.rc1217640889@nixpkgs.nixlore.dev>
References: <235990@nixpkgs.nixlore.dev> <235990.rc1217640889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235990#discussion_r1217718655
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -75,7 +75,9 @@ let
>                      then if lib.versionOlder version "1.78" then "mips1" else "mips"
>                      else if stdenv.hostPlatform.parsed.cpu.name == "s390x" then "s390x"
>                      else toString stdenv.hostPlatform.parsed.cpu.family}"
> -    "binary-format=${toString stdenv.hostPlatform.parsed.kernel.execFormat.name}"
> +    "binary-format=${if toString stdenv.hostPlatform.parsed.kernel.execFormat.name == "macho"

I'd really have rathered that this was a separate change.  It's unrelated to this PR.
