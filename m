From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Fri, 15 Jan 2021 22:02:50 +0000
Message-ID: <108562.rc558616378@nixpkgs.nixlore.dev>
In-Reply-To: <108562.patch.481e1d3a77e1@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.patch.481e1d3a77e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r558616378
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/default.nix b/pkgs/development/interpreters/octave/default.nix
> @@ -90,121 +92,147 @@ let
> [...]
> -    broken = enableJIT;
> -    platforms = if overridePlatforms == null then
> -      (with stdenv.lib; platforms.linux ++ platforms.darwin)
> -    else overridePlatforms;
> +    meta = {
> +      homepage = "https://www.gnu.org/software/octave/";
> +      license = stdenv.lib.licenses.gpl3Plus;
> +      maintainers = with stdenv.lib.maintainers; [ raskin doronbehar ];

```suggestion
    meta = with lib; {
      homepage = "https://www.gnu.org/software/octave/";
      license = licenses.gpl3Plus;
      maintainers = with maintainers; [ raskin doronbehar ];
```
