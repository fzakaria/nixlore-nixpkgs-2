From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskellPackages.hledger*: refactors
Date: Thu, 08 Jun 2023 17:58:05 +0000
Message-ID: <236682.rc1223380951@nixpkgs.nixlore.dev>
In-Reply-To: <236682.patch.29407075d952@nixpkgs.nixlore.dev>
References: <236682@nixpkgs.nixlore.dev> <236682.patch.29407075d952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236682#discussion_r1223380951
X-GitHub-Login: DamienCassou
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

according to the header in configuration-nix.nix, it feels like this line should stay in configuration-common.nix. I have nothing against moving it though.
