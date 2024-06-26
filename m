From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.meta.getLicenseFromSpdxIdOr: init
Date: Wed, 26 Jun 2024 02:44:40 +0000
Message-ID: <149990.rc1653850458@nixpkgs.nixlore.dev>
In-Reply-To: <149990.rc1558108473@nixpkgs.nixlore.dev>
References: <149990@nixpkgs.nixlore.dev> <149990.rc1558108473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149990#discussion_r1653850458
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

> I'd say let's just introduce the -Or variant for now. One step at a time :)

Addressed.

Please take a look.
