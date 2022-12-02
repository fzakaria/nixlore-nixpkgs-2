From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.postgrest: 9.0.1 -> 10.1.1
Date: Fri, 02 Dec 2022 15:00:03 +0000
Message-ID: <204112.rc1038229508@nixpkgs.nixlore.dev>
In-Reply-To: <204112.rc1038217341@nixpkgs.nixlore.dev>
References: <204112@nixpkgs.nixlore.dev> <204112.rc1038217341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204112#discussion_r1038229508
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2313,4 +2312,15 @@ self: super: {
>    # multiple bounds too strict
>    co-log-polysemy = doJailbreak super.co-log-polysemy;
>    co-log-polysemy-formatting = doJailbreak super.co-log-polysemy-formatting;
> +
> +  # 2022-12-02: Needs newer postgrest package

`doJailbreak` is needed for dependency issues:
```bash
Setup: Encountered missing or private dependencies:
       > HTTP >=4000.3.7 && <4000.4,
       > lens-aeson >=1.0.1 && <1.2,
       > optparse-applicative >=0.13 && <0.17
```
Meanwhile, `doCheck` is actually disabled for all pgSQL packages as they require a running server.
