From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openbabel: 2.4 -> 3.1.1
Date: Sun, 17 Jan 2021 10:03:00 +0000
Message-ID: <107845.rc559126759@nixpkgs.nixlore.dev>
In-Reply-To: <107845.patch.aadf7a50d777@nixpkgs.nixlore.dev>
References: <107845@nixpkgs.nixlore.dev> <107845.patch.aadf7a50d777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107845#discussion_r559126759
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15779,7 +15779,9 @@ in
>    };
>    openal = openalSoft;
>  
> -  openbabel = callPackage ../development/libraries/openbabel { };
> +  openbabel2 = callPackage ../development/libraries/openbabel2 { };
> +
> +  openbabel = callPackages ../development/libraries/openbabel { };

```suggestion
  openbabel = openbabel3;
  openbabel2 = callPackage ../development/libraries/openbabel/2.nix { };
  openbabel3 = callPackages ../development/libraries/openbabel { };
```
