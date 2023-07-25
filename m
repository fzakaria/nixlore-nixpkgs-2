From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add `stdenv.isAvailable pkg`
Date: Tue, 25 Jul 2023 10:21:28 +0000
Message-ID: <245322.rc1273322422@nixpkgs.nixlore.dev>
In-Reply-To: <245322.rc1273308473@nixpkgs.nixlore.dev>
References: <245322@nixpkgs.nixlore.dev> <245322.rc1273308473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245322#discussion_r1273322422
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -304,6 +304,11 @@ let
>      outputsToInstall = listOf str;
>      position = str;
>      available = unspecified;
> +    availability = unspecified;

> Because then I don't think we really need to add this to this list

I tried removing this and the meta check failed.

Ideally I'd like to give types for the subcomponents of `availability` (see the following four lines which are commented out) -- but apparently `lib.types` doesn't have "struct types" like yants does?  Or maybe I just can't figure out how to express them.

> At the very least, this should not be located in the "Weirder stuff that doesn't appear in the documentation?" section

If this PR is merged **I will absolutely update the documentation.**

I'd like to do that in a separate PR because our documentation standards are much higher now (hooray!) and mixing together feedback on the code vs feedback on the documentation tends to make both discussions harder to follow.
