From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mplus-outline-fonts: add github release
Date: Wed, 23 Mar 2022 06:48:58 +0000
Message-ID: <151705.rc832902376@nixpkgs.nixlore.dev>
In-Reply-To: <151705.patch.6c5a2b69b459@nixpkgs.nixlore.dev>
References: <151705@nixpkgs.nixlore.dev> <151705.patch.6c5a2b69b459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151705#discussion_r832902376
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/mplus-outline-fonts/default.nix b/pkgs/data/fonts/mplus-outline-fonts/default.nix
> @@ -1,25 +1,67 @@
> [...]
> +
> +    fetcher = fetchzip;
> +    variant = "OSDN";
> +    license = lib.licenses.mit;
> +
> +    overrides = {
> +
> +      url = "mirror://osdn/mplus-fonts/62344/mplus-TESTFLIGHT-063a.tar.xz";

```suggestion
in {
  osdnRelease = makePackage rec {
    fetcher = fetchzip;
    variant = "OSDN";
    license = lib.licenses.mit;

    overrides = {
      url = "mirror://osdn/mplus-fonts/62344/mplus-TESTFLIGHT-063a.tar.xz";
```
