From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add `stdenv.isAvailable pkg`
Date: Tue, 25 Jul 2023 10:30:58 +0000
Message-ID: <245322.rc1273335385@nixpkgs.nixlore.dev>
In-Reply-To: <245322.rc1273308473@nixpkgs.nixlore.dev>
References: <245322@nixpkgs.nixlore.dev> <245322.rc1273308473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245322#discussion_r1273335385
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -304,6 +304,11 @@ let
>      outputsToInstall = listOf str;
>      position = str;
>      available = unspecified;
> +    availability = unspecified;

Yeah I've been struggling with this a lot too when trying to implement RFC 127. `lib.types` has clumsy struct types in form of submodules, however checking them is a pain (it `throw`s, and we have to `tryEval` to get around that, at the cost of losing any helpful error messages. Also, performance issues). See https://github.com/NixOS/nixpkgs/pull/177272#issuecomment-1621946623 for more details.

The solution I'm tentatively going for is https://github.com/NixOS/nixpkgs/pull/177272/files#diff-8d6de52a69f8de7972d373a09d7a0747f88017b71242cd7bc241d61dd431101dR468-R537, I could factor out the changes to `checkMetaAttr` if you want to make use of that as well.

For now, maybe just move those lines into a section commented with "automatically generated in check-meta" or something
