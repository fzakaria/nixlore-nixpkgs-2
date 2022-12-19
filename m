From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add `developDerivation`
Date: Mon, 19 Dec 2022 21:15:25 +0000
Message-ID: <206915.rc1052641414@nixpkgs.nixlore.dev>
In-Reply-To: <206915.patch.55124707d7f3@nixpkgs.nixlore.dev>
References: <206915@nixpkgs.nixlore.dev> <206915.patch.55124707d7f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206915#discussion_r1052641414
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -478,6 +478,19 @@ in
>  lib.extendDerivation
>    validity.handled
>    ({
> +     # a recreation in Nix of the derivation produced by the cli when calling `nix develop`
> +     # one can call `nix print-dev-env` from a script on this derivations output to enter shell
> +     # in a non-interactive script, and is also a way to guarantee we capture the devshell as a
> +     # a build dependency for such a script.
> +     developDerivation = let

`devShell`? That is what the other POC focusing on interfaces suggests.
