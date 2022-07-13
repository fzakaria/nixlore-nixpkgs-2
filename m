From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to remove the default themes and plugins from services.wordpress as well as update wordpress?
Date: Wed, 13 Jul 2022 20:03:55 +0000
Message-ID: <161168.c1183625965@nixpkgs.nixlore.dev>
In-Reply-To: <161168@nixpkgs.nixlore.dev>
References: <161168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161168#issuecomment-1183625965
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While not a convenient solution I did this:

```
patchedWordpress = pkgs.wordpress.overrideAttrs (old: {

  installPhase = old.installPhase + ''
    # Remove the default wordpress themes (to not get bothered about updates).
    rm -rf $out/share/wordpress/wp-content/themes/twentytwenty
    rm -rf $out/share/wordpress/wp-content/themes/twentytwentyone
    rm -rf $out/share/wordpress/wp-content/themes/twentytwentytwo
    # Remove default not used plugins (to not get bothered about updates).
    rm -rf $out/share/wordpress/wp-content/plugins/akismet
    rm -rf $out/share/wordpress/wp-content/plugins/hello.php
  '';
});

services.wordpress.sites."yourwebsite.com".package = patchedWordpress;

```
