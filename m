From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] GnuCash: refactor in support of enabling GSettings
Date: Mon, 10 Jan 2022 12:18:11 +0000
Message-ID: <152518.rc781142076@nixpkgs.nixlore.dev>
In-Reply-To: <152518.patch.7b74a76d9b8d@nixpkgs.nixlore.dev>
References: <152518@nixpkgs.nixlore.dev> <152518.patch.7b74a76d9b8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152518#discussion_r781142076
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnucash/default.nix b/pkgs/applications/office/gnucash/default.nix
> @@ -1,106 +1,210 @@
> [...]
> +
> +  # GnuCash cli utils' Perl requirements
> +  propagatedBuildInputs = with perlPackages; [
> +    DateManip
> +    FinanceQuote
> +  ];
> +
> +  patches = [ ./0001-changes.patch ]; # this patch disables test-gnc-timezone and test-gnc-datetime which fail due to nix datetime challenges

```suggestion
  patches = [
    # disables test-gnc-timezone and test-gnc-datetime which fail due to nix datetime challenges
    ./0001-changes.patch
  ];
```
patch comments always go before the patch the belong to
