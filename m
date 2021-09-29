From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regclient: init 0.3.8
Date: Wed, 29 Sep 2021 21:58:20 +0000
Message-ID: <139954.rc718914065@nixpkgs.nixlore.dev>
In-Reply-To: <139954.rc718880002@nixpkgs.nixlore.dev>
References: <139954@nixpkgs.nixlore.dev> <139954.rc718880002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139954#discussion_r718914065
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14660,6 +14660,11 @@ with pkgs;
>  
>    redo-sh = callPackage ../development/tools/build-managers/redo-sh { };
>  
> +  regclient = callPackage ../development/tools/regclient { };
> +  regbot = regclient.regbot;
> +  regctl = regclient.regctl;
> +  regsync = regclient.regsync;

no but the following is shorter and less repetetive.

```suggestion
  inherit (regclient) regbot regctl regsync;
```
