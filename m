From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exaile: init at 4.1.1
Date: Tue, 27 Apr 2021 11:07:17 +0000
Message-ID: <120761.rc621104501@nixpkgs.nixlore.dev>
In-Reply-To: <120761.patch.2a7446d521d2@nixpkgs.nixlore.dev>
References: <120761@nixpkgs.nixlore.dev> <120761.patch.2a7446d521d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120761#discussion_r621104501
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/exaile/default.nix b/pkgs/applications/audio/exaile/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +    gobject-introspection
> +    makeWrapper
> +    wrapGAppsHook
> +  ] ++ optionals documentationSupport [
> +    help2man
> +    python3.pkgs.sphinx
> +    python3.pkgs.sphinx_rtd_theme
> +  ] ++ optional translationSupport gettext;

```suggestion
  ] ++ lib.optionals documentationSupport [
    help2man
    python3.pkgs.sphinx
    python3.pkgs.sphinx_rtd_theme
  ] ++ lib.optional translationSupport gettext;
```
