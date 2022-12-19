From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add `developDerivation`
Date: Mon, 19 Dec 2022 21:39:40 +0000
Message-ID: <206915.rc1052659239@nixpkgs.nixlore.dev>
In-Reply-To: <206915.patch.55124707d7f3@nixpkgs.nixlore.dev>
References: <206915@nixpkgs.nixlore.dev> <206915.patch.55124707d7f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206915#discussion_r1052659239
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -478,6 +478,19 @@ in
>  lib.extendDerivation
>    validity.handled
>    ({
> +     # a recreation in Nix of the derivation produced by the cli when calling `nix develop`

So this is duplicate code, which will go out of sync because of the distinct release cadence.
Furthermore, `nix develop` is already legacy code in my view, because of the architectural flaws outlined in https://github.com/NixOS/nix/issues/7468#issuecomment-1356401975 and related threads.
