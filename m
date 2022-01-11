From: "StephenWithPH" <StephenWithPH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GnuCash: refactor in support of enabling GSettings
Date: Tue, 11 Jan 2022 03:51:14 +0000
Message-ID: <152518.rc781739251@nixpkgs.nixlore.dev>
In-Reply-To: <152518.rc781142692@nixpkgs.nixlore.dev>
References: <152518@nixpkgs.nixlore.dev> <152518.rc781142692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152518#discussion_r781739251
X-GitHub-Login: StephenWithPH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnucash/default.nix b/pkgs/applications/office/gnucash/default.nix
> @@ -1,106 +1,210 @@
> [...]
> -    export LD_LIBRARY_PATH=$PWD/lib:$PWD/lib/gnucash:$PWD/lib/gnucash/test:$PWD/lib/gnucash/test/future''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH
> -    export NIX_CFLAGS_LINK="-lgtest -lgtest_main"
> -    make test-scm-query test-split-register-copy-ops test-link-ofx test-import-backend test-import-account-matcher test-import-pending-matches test-qofquerycore test-import-map test-gnc-numeric test-gnc-rational test-gnc-int128 test-qofsession test-kvp-value test-gnc-guid test-numeric test-vendor test-job test-employee test-customer test-address test-business test-recurrence test-transaction-voiding test-transaction-reversal test-split-vs-account test-tokenizer test-aqb test-import-parse test-link-module-tax-us test-dynload test-agedver test-incompatdep test-modsysver test-load-c test-gnc-path-util test-xml2-is-file test-load-example-account test-query test-querynew test-lots test-group-vs-book test-account-object test-engine test-qof test-commodities test-object test-guid test-load-engine test-userdata-dir-invalid-home test-userdata-dir test-resolve-file-path test-gnc-glib-utils test-sqlbe test-column-types test-backend-dbi test-xml-transaction test-xml-pricedb test-xml-commodity test-xml-account test-string-converters test-load-backend test-kvp-frames test-dom-converters1 test-autoclear test-sx test-print-parse-amount gncmod-futuremodsys
> +    make \
> +      test-account-object \
> +      test-address \
> +      test-agedver \
> +      test-app-utils \

I added those in https://github.com/NixOS/nixpkgs/pull/150356 when re-enabling checks. Roughly a third of the tests fail without those. The core of the problem is that it seems GnuCash expects those to just exist before running make. See https://github.com/NixOS/nixpkgs/pull/150356#issuecomment-991820624

If I understand correctly, I would have to patch those out similar to what I did in https://github.com/NixOS/nixpkgs/blob/37b0c5d39a87a231886effbde814257182b5be0c/pkgs/applications/office/gnucash/0001-changes.patch . I fear that would get ugly quickly.

I chose to prefer checks over no checks at the expense of the ugly list above.
