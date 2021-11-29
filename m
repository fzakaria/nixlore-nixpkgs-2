From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/meta: add getLicenseFromSpdxId function (resumed)
Date: Mon, 29 Nov 2021 16:41:31 +0000
Message-ID: <141856.rc758543226@nixpkgs.nixlore.dev>
In-Reply-To: <141856.patch.60950f739e0f@nixpkgs.nixlore.dev>
References: <141856@nixpkgs.nixlore.dev> <141856.patch.60950f739e0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141856#discussion_r758543226
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix
> @@ -99,4 +99,27 @@ rec {
> [...]
> +
> +     Example:
> +       lib.getLicenseFromSpdxId "MIT" == lib.licenses.mit
> +       => true
> +       lib.getLicenseFromSpdxId "mIt" == lib.licenses.mit
> +       => true
> +       lib.getLicenseFromSpdxId "MY LICENSE"
> +       => { shortName = "MY LICENSE"; }

Hmm, shouldn't this return an error or an indication that the string doesn't represent a known SPDX license?
