From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages_8_16.coq-lsp: init at 0.1.6+8.16
Date: Sat, 11 Feb 2023 16:41:19 +0000
Message-ID: <213397.rc1103657622@nixpkgs.nixlore.dev>
In-Reply-To: <213397.rc1094305644@nixpkgs.nixlore.dev>
References: <213397@nixpkgs.nixlore.dev> <213397.rc1094305644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213397#discussion_r1103657622
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/coq-lsp/default.nix b/pkgs/development/coq-modules/coq-lsp/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  useDune = true;
> +
> +  release."0.1.4+v8.16".sha256 = "sha256-5jztvAKpCFehtxu9Kw2inbPUZYVFIMcIoD5/u1WBuyI=";
> +
> +  inherit version;
> +  defaultVersion = with lib.versions; lib.switch coq.coq-version [
> +    { case = range "8.16" "8.17"; out = "0.1.4+v8.16"; }
> +  ] null;

You might not need to change your actual tagging scheme -- since `mkDerivation` accepts arbitrary key/values, you could define a `packageVersion = "0.1.4"` and compose the derivation's `version` as `"${packageVersion}+${coq.coq-version}"` and the source tag as `"${packageVersion}+v${coq.coq-version}"`
