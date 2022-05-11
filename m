From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.clickgen: 1.1.9 -> 1.2.0, mark as broken on darwin
Date: Wed, 11 May 2022 23:39:28 +0000
Message-ID: <172436.rc870832691@nixpkgs.nixlore.dev>
In-Reply-To: <172436.patch.8878fa39bed6@nixpkgs.nixlore.dev>
References: <172436@nixpkgs.nixlore.dev> <172436.patch.8878fa39bed6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172436#discussion_r870832691
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clickgen/default.nix b/pkgs/development/python-modules/clickgen/default.nix
> @@ -41,5 +56,6 @@ buildPythonPackage rec {
>      '';
>      license = licenses.mit;
>      maintainers = with maintainers; [ AdsonCicilioti ];
> +    broken = stdenv.isDarwin;

```suggestion
    # fails with:
    # ld: unknown option: -zdefs
    broken = stdenv.isDarwin;
```
