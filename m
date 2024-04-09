From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.meta.getLicenseFromSpdxIdOr: init
Date: Tue, 09 Apr 2024 18:16:14 +0000
Message-ID: <149990.rc1558108473@nixpkgs.nixlore.dev>
In-Reply-To: <149990.patch.10d2e6c906ab@nixpkgs.nixlore.dev>
References: <149990@nixpkgs.nixlore.dev> <149990.patch.10d2e6c906ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149990#discussion_r1558108473
X-GitHub-Login: infinisil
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

```suggestion
  getLicenseFromSpdxIdOr =
```

This is then similar to `spdxLicenses.${ ... } or default`
