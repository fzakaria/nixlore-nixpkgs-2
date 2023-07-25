From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add `stdenv.isAvailable pkg`
Date: Tue, 25 Jul 2023 10:07:41 +0000
Message-ID: <245322.rc1273308473@nixpkgs.nixlore.dev>
In-Reply-To: <245322.patch.4141be04fe0f@nixpkgs.nixlore.dev>
References: <245322@nixpkgs.nixlore.dev> <245322.patch.4141be04fe0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245322#discussion_r1273308473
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

I think `availability` is automatically generated and not to be manually specified? Because then I don't think we really need to add this to this list, since it won't be part of the type check. (Maybe add a check that it *isn't* manually specified then?) At the very least, this should not be located in the "Weirder stuff that doesn't appear in the documentation?" section ^^
