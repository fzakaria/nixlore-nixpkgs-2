From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't open file chooser in chromium with --gtk-version=4
Date: Fri, 28 Apr 2023 19:01:40 +0000
Message-ID: <228770.c1527972379@nixpkgs.nixlore.dev>
In-Reply-To: <228770@nixpkgs.nixlore.dev>
References: <228770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228770#issuecomment-1527972379
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Temporary very weird fix:

```nix
{ stdenv, chromium, wrapGAppsHook4 }:

stdenv.mkDerivation {
  name = "chromium-wrapped";
  src = chromium;

  nativeBuildInputs = [ wrapGAppsHook4 ];

  installPhase = ''
    mkdir -p $out
    cp -r ./* $out/
  '';
}
```

It works btw
