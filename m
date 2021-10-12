From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] lib/meta: add getLicenseFromSpdxId function
Date: Tue, 12 Oct 2021 16:11:17 +0000
Message-ID: <141221.rc727293272@nixpkgs.nixlore.dev>
In-Reply-To: <141221.r777590620@nixpkgs.nixlore.dev>
References: <141221@nixpkgs.nixlore.dev> <141221.r777590620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141221#discussion_r727293272
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix
> @@ -99,4 +99,33 @@ rec {
> [...]
> +       => { shortName = "UNKNOWN"; }
> +       lib.getLicenseFromSpdxId "MY LICENSE"
> +       => { shortName = "MY LICENSE"; }
> +
> +     TODO: support expression syntax (OR, AND, etc)
> +  */
> +  getLicenseFromSpdxId = licstr:
> +    if licstr == "UNLICENSED" then

And this special case should probably be moved outside of this function since this is specific to the call site and is not standardized by SPDX. Also very confusing because "Unlicense" is a valid identifier
