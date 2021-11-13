From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Sat, 13 Nov 2021 20:16:47 +0000
Message-ID: <133984.rc748761587@nixpkgs.nixlore.dev>
In-Reply-To: <133984.patch.d633b3bc1d5b@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev> <133984.patch.d633b3bc1d5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#discussion_r748761587
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/pages.nix b/pkgs/applications/version-management/sourcehut/pages.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "sha256-SwKiNqsPbUgJyj8qSY1c7dwDiEMznEWmFun57YmDRKw=";
> +  };
> +
> +in
> +buildGoModule {
> +  inherit src version;
> +  pname = "pagessrht";
> +  vendorSha256 = "sha256-udr+1y5ApQCSPhs3yQTTi9QfzRbz0A9COYuFMjQGa74=";

```suggestion

buildGoModule rec {
  pname = "pagessrht";
  version = "0.5.0";

  src = fetchFromSourcehut {
    owner = "~sircmpwn";
    repo = "pages.sr.ht";
    rev = version;
    sha256 = "sha256-SwKiNqsPbUgJyj8qSY1c7dwDiEMznEWmFun57YmDRKw=";
  };

  vendorSha256 = "sha256-udr+1y5ApQCSPhs3yQTTi9QfzRbz0A9COYuFMjQGa74=";
```
