From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Thu, 29 Jul 2021 12:03:50 +0000
Message-ID: <131891.rc679087775@nixpkgs.nixlore.dev>
In-Reply-To: <131891@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#discussion_r679087775
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/makeicns/default.nix b/pkgs/applications/graphics/makeicns/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  patches = [ ./patch-IconFamily.m.diff
> +              ./Makefile.patch ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -D makeicns $out/bin/makeicns
> +  '';

```suggestion
  src = fetchurl {
    url = "https://distfiles.macports.org/makeicns/makeicns-${version}.tar.bz2";
    sha256 = "1f6ydncnjfv86acaw4gcsa34ala65yjczhmrja6yscybhj6lpr0h";
  };

  dontConfigure = true;

  buildInputs = [ Foundation AppKit Cocoa ];

  patches = [
    ./patch-IconFamily.m.diff
    ./Makefile.patch
  ];

  installPhase = ''
    runHook preInstall

    install -D makeicns $out/bin/makeicns

    runHook postInstall
  '';
```
