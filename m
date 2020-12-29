From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emulsion: init at 7.2
Date: Tue, 29 Dec 2020 12:21:51 +0000
Message-ID: <107831.rc549684346@nixpkgs.nixlore.dev>
In-Reply-To: <107831.patch.b4a9a5ad71e7@nixpkgs.nixlore.dev>
References: <107831@nixpkgs.nixlore.dev> <107831.patch.b4a9a5ad71e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107831#discussion_r549684346
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/emulsion/default.nix b/pkgs/applications/graphics/emulsion/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    Foundation
> +    OpenGL
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -D $releaseDir/emulsion $out/bin/emulsion
> +  '' + lib.optionals (!stdenv.isDarwin) ''

As far as I remember, patchelf runs in Linux only. So, instead of testing if "it is not Darwin", would be better to test if
"it is Linux". There are other systems besides Darwin and Linux that Nixpkgs (tries to) support.
