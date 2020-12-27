From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxwidgets-kicad-macos init at 3.0.4
Date: Sun, 27 Dec 2020 01:35:48 +0000
Message-ID: <98538.rc549051300@nixpkgs.nixlore.dev>
In-Reply-To: <98538.patch.1832b2aedc57@nixpkgs.nixlore.dev>
References: <98538@nixpkgs.nixlore.dev> <98538.patch.1832b2aedc57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98538#discussion_r549051300
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wxwidgets/3.0/kicad.nix b/pkgs/development/libraries/wxwidgets/3.0/kicad.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  configureFlags =
> +    [ "--disable-precomp-headers" "--enable-mediactrl"
> +      (if compat24 then "--enable-compat24" else "--disable-compat24")
> +      (if compat26 then "--enable-compat26" else "--disable-compat26")
> +      "--with-cocoa" "--with-macosx-version-min=10.10"
> +      "--enable-webview" "--enable-webview-webkit"
> +      "--enable-unicode" "--with-opengl"

```suggestion
    [
      "--disable-precomp-headers"
      (if compat24 then "--enable-compat24" else "--disable-compat24")
      (if compat26 then "--enable-compat26" else "--disable-compat26")
      "--enable-mediactrl"
      "--enable-unicode"
      "--enable-webview"
      "--enable-webview-webkit"
      "--with-cocoa"
      "--with-macosx-version-min=10.10"
      "--with-opengl"
```
