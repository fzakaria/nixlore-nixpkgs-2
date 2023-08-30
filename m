From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fetchers: Add `fetchDebianPatch`
Date: Wed, 30 Aug 2023 08:00:21 +0000
Message-ID: <252225.rc1309852525@nixpkgs.nixlore.dev>
In-Reply-To: <252225.patch.76aedfaaeeae@nixpkgs.nixlore.dev>
References: <252225@nixpkgs.nixlore.dev> <252225.patch.76aedfaaeeae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252225#discussion_r1309852525
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchdebianpatch/tests.nix b/pkgs/build-support/fetchdebianpatch/tests.nix
> @@ -0,0 +1,11 @@
> +{ testers, fetchDebianPatch, ... }:
> +
> +{
> +  simple = testers.invalidateFetcherByDrvHash fetchDebianPatch {
> +    pname = "pysimplesoap";
> +    version = "1.16.2";
> +    debianRevision = "5";
> +    patch = "Add-quotes-to-SOAPAction-header-in-SoapClient";

Once this is merged, I'd need someone to archive the patches on `tarballs.nixos.org` to ensure the tests do not fail, should `pysimplesoap/1.16.2-5` or `libfile-pid-perl/1.01-2` be gone from `sources.d.o`:
```
$ ~nixpkgs/maintainers/scripts/copy-tarballs.pl --expr pkgs.fetchDebianPatch.tests
```
