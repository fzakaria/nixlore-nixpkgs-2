From: "heilkn" <heilkn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FreeCAD crashes when selecting color of a solid
Date: Tue, 12 May 2026 22:46:32 +0000
Message-ID: <179228.c4435454660@nixpkgs.nixlore.dev>
In-Reply-To: <179228@nixpkgs.nixlore.dev>
References: <179228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179228#issuecomment-4435454660
X-GitHub-Login: heilkn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there is a regression in 25.11. FreeCAD 1.1.0 crashes when opening a color picker. If I apply the fix from #179907 with the following overlay 
```nix
freecad = (
  super.freecad.overrideAttrs (
    final: prev: {
      nativeBuildInputs = prev.nativeBuildInputs ++ [ super.wrapGAppsHook3 ];
    }
  )
);
```
the crash goes away.
