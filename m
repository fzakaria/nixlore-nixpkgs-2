From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mindustry: unbreak
Date: Wed, 24 Nov 2021 12:16:52 +0000
Message-ID: <146557.rc756005652@nixpkgs.nixlore.dev>
In-Reply-To: <146557.patch.4179df352ba3@nixpkgs.nixlore.dev>
References: <146557@nixpkgs.nixlore.dev> <146557.patch.4179df352ba3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146557#discussion_r756005652
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mindustry/default.nix b/pkgs/games/mindustry/default.nix
> @@ -157,9 +165,11 @@ stdenv.mkDerivation rec {
>    '' + optionalString enableClient ''
>      gradle --offline --no-daemon jnigenBuild -Pbuildversion=${buildVersion}
>      gradle --offline --no-daemon sdlnatives -Pdynamic -Pbuildversion=${buildVersion}
> +    glewlib=${lib.getLib glew}/lib/libGLEW.so
> +    sdllib=${lib.getLib SDL2}/lib/libSDL2.so

```suggestion
```
