From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskellPackages.hledger*: refactors
Date: Thu, 08 Jun 2023 18:27:21 +0000
Message-ID: <236682.rc1223409113@nixpkgs.nixlore.dev>
In-Reply-To: <236682.rc1223380951@nixpkgs.nixlore.dev>
References: <236682@nixpkgs.nixlore.dev> <236682.rc1223380951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236682#discussion_r1223409113
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -245,10 +245,16 @@ self: super: builtins.intersectAttrs super {
>        hledger = installHledgerManPages super.hledger;
>        hledger-web = installHledgerManPages (hledgerWebTestFix super.hledger-web);
>        hledger-ui = installHledgerManPages super.hledger-ui;
> +
> +      hledger_1_30_1 = installHledgerManPages
> +        (doDistribute (super.hledger_1_30_1.override {
> +          hledger-lib = self.hledger-lib_1_30;

In a way it will always be necessary, just for different versions. In any case it's just simpler having everything in one place…
