From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcaddy: init at 0.3.1
Date: Mon, 19 Sep 2022 07:15:31 +0000
Message-ID: <191883.c1250652290@nixpkgs.nixlore.dev>
In-Reply-To: <191883@nixpkgs.nixlore.dev>
References: <191883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191883#issuecomment-1250652290
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, here is how I am using this in an overlay:

```
final: prev:
let
  plugins = [
    "github.com/dunglas/vulcain@v0.4.0"
    "github.com/dunglas/vulcain/caddy@f2d77e93a75ea803607bbc816c7eb1d534a2e7bc"
  ];
in
with final;
{
  caddy = stdenv.mkDerivation rec {
    pname = "caddy";
    version = "2.5.2";
    dontUnpack = true;

    nativeBuildInputs = [ git go xcaddy ];

    buildPhase = let
      pluginArgs = lib.concatMapStringsSep " " (plugin: "--with ${plugin}") plugins;
    in ''
      runHook preBuild

      ${xcaddy}/bin/xcaddy build "v${version}" ${pluginArgs}

      runHook postBuild
    '';

    installPhase = ''
      runHook preInstall

      mkdir -p $out/bin
      mv caddy $out/bin

      runHook postInstall
    '';
  };
}
```
