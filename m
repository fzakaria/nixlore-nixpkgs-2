From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.22.0
Date: Tue, 17 May 2022 05:32:56 +0000
Message-ID: <171577.rc874383554@nixpkgs.nixlore.dev>
In-Reply-To: <171577.rc874181582@nixpkgs.nixlore.dev>
References: <171577@nixpkgs.nixlore.dev> <171577.rc874181582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171577#discussion_r874383554
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -0,0 +1,112 @@
> [...]
> +    repo = "playwright-python";
> +    rev = "v${version}";
> +    sha256 = "sha256-+q95w1UMCEZeYeXvlLagixUAROakdJFrIBy1rPMyYZc=";
> +  };
> +
> +  format = "pyproject";
> +
> +  playwright-driver = stdenv.mkDerivation {

`driver.nix`
```nix
{ fetchzip, whatever, elsee, playwrightVersion }:

stdenv.mkDerivation { ... }
```
`default.nix`
```nix
  playwright-driver = callPackage ./driver.nix { playwrightVersion = version; }
  # maybe pkgs.callPackage, I dunno
```
