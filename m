From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.meta.getLicenseFromSpdxIdOr: init
Date: Wed, 17 Apr 2024 00:37:42 +0000
Message-ID: <149990.rc1568072955@nixpkgs.nixlore.dev>
In-Reply-To: <149990.rc1558108473@nixpkgs.nixlore.dev>
References: <149990@nixpkgs.nixlore.dev> <149990.rc1558108473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149990#discussion_r1568072955
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix
> @@ -139,18 +140,34 @@ rec {
> [...]
> +     lib.getLicenseFromSpdxId' "MY LICENSE" lib.licenses.free == lib.licenses.free
> +     => true
> +     lib.getLicenseFromSpdxId' "MY LICENSE" null
> +     => null
> +     lib.getLicenseFromSpdxId' "MY LICENSE" (builtins.abort "No SPDX ID matches MY LICENSE")
> +     => error: evaluation aborted with the following error message: 'No SPDX ID matches MY LICENSE'
> +  */
> +  getLicenseFromSpdxId' =

> If I could roll back time, I would've wanted getLicenseFromSpdxId to throw an error in case there's no match. Implicit defaults are not a great thing. I'd be interested in deprecating this function in the future, instead preferring getLicenseFromSpdxIdOr.

Throwing when unmatched and deprecating `getLicenseFromSpdxId` both sound doable, and the introduction of `getLicenseFromSpdxOr` provides a great opportunity for such changes. Which do you think we should proceed?
