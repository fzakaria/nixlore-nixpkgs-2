From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emulsion: init at 7.2
Date: Wed, 30 Dec 2020 11:54:19 +0000
Message-ID: <107831.rc550168667@nixpkgs.nixlore.dev>
In-Reply-To: <107831.rc549751726@nixpkgs.nixlore.dev>
References: <107831@nixpkgs.nixlore.dev> <107831.rc549751726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107831#discussion_r550168667
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/emulsion/default.nix b/pkgs/applications/graphics/emulsion/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    Foundation
> +    OpenGL
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -D $releaseDir/emulsion $out/bin/emulsion
> +  '' + lib.optionals (stdenv.isLinux) ''

I am trying to make sense of this:

```
while evaluating the attribute 'installPhase' at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-0/pkgs/applications/graphics/emulsion/default.nix:67:3:
cannot coerce a list to a string, at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-0/pkgs/applications/graphics/emulsion/default.nix:67:18
```
