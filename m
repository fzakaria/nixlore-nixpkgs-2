From: "ejgallego" <ejgallego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages_8_16.coq-lsp: init at 0.1.6+8.16
Date: Tue, 07 Feb 2023 12:10:54 +0000
Message-ID: <213397.rc1098577880@nixpkgs.nixlore.dev>
In-Reply-To: <213397.rc1094305644@nixpkgs.nixlore.dev>
References: <213397@nixpkgs.nixlore.dev> <213397.rc1094305644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213397#discussion_r1098577880
X-GitHub-Login: ejgallego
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

It should yes! Something that has been brought to my attention is whether the branch names should be `+v8.16` or `+8.16`, it seems the lastest scheme is the standard (including in some of my packages) so I'm unsure if I should tweak the tag names for the upcoming releases (and add the corresponding aliases back)

Any advice you folks have here as to easy packaging is most welcome.
