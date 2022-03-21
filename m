From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pip-audit: init at 2.0.0
Date: Mon, 21 Mar 2022 20:17:48 +0000
Message-ID: <163588.rc831507648@nixpkgs.nixlore.dev>
In-Reply-To: <163588.patch.1d17d14cb72c@nixpkgs.nixlore.dev>
References: <163588@nixpkgs.nixlore.dev> <163588.patch.1d17d14cb72c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163588#discussion_r831507648
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pip-audit/default.nix b/pkgs/development/tools/pip-audit/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +      # ansible doesn't support resolvelib > 0.6.0 and can't have an override
> +      resolvelib = super.resolvelib.overridePythonAttrs (oldAttrs: rec {
> +        version = "0.8.1";
> +        src = fetchFromGitHub {
> +          owner = "sarugaku";
> +          repo = "resolvelib";
> +          rev = version;
> +          sha256 = "sha256-QDHEdVET7HN2ZCKxNUMofabR+rxJy0erWhNQn91D7eI=";

```suggestion
          sha256 = "1qpd0gg9yl0kbamlgjs9pkxd39kx511kbc92civ77v0ka5sw8ca0";
```

```
  wanted: sha256:1qpd8gfryl0kbamlgjs9pkxd39kx511kbc92civ77v0ka5sw8ca0
  got:    sha256:1qpd0gg9yl0kbamlgjs9pkxd39kx511kbc92civ77v0ka5sw8ca0
```
