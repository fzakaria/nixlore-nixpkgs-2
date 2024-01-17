From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tachidesk-server: init at 0.7.0
Date: Wed, 17 Jan 2024 23:18:06 +0000
Message-ID: <257733.rc1456608270@nixpkgs.nixlore.dev>
In-Reply-To: <257733.rc1456525504@nixpkgs.nixlore.dev>
References: <257733@nixpkgs.nixlore.dev> <257733.rc1456525504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257733#discussion_r1456608270
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tachidesk-server/package.nix b/pkgs/by-name/ta/tachidesk-server/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ];
> +
> +  buildCommand = ''
> +    makeWrapper ${jdk}/bin/java $out/bin/tachidesk-server \
> +      --add-flags "-Dsuwayomi.tachidesk.config.server.initialOpenInBrowserEnabled=false -jar $src"
> +  '';

Then I think it would be better if you wrote it like this (same goes for komga, but let's take that another time):

```
# I think you might have to do this, so it doesn't try to unzip the jar
dontUnpack = true;

buildPhase = ''
  runHook preBuild
  
  makeWrapper ${jdk}/bin/java $out/bin/tachidesk-server \
    --add-flags "-Dsuwayomi.tachidesk.config.server.initialOpenInBrowserEnabled=false -jar $src"
  
  runHook postBuild
'';
```
