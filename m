From: "psydvl" <psydvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cambalache: init at 0.8.0
Date: Mon, 13 Dec 2021 14:21:56 +0000
Message-ID: <138940.c992529411@nixpkgs.nixlore.dev>
In-Reply-To: <138940@nixpkgs.nixlore.dev>
References: <138940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138940#issuecomment-992529411
X-GitHub-Login: psydvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Idea:
Since gtk4-broadwayd not necessary dependency and for now not separable from gtk4.dev, it can be brought out as option like `useGTK4Broadwayd`

``` patch
-{ stdenv
+{ stdenv, lib
---
---
+, useGTK3Broadwayd ? false
+, useGTK4Broadwayd ? false
}:
```

``` patch
  preFixup = ''
    # Let python wrapper use GNOME flags.
    makeWrapperArgs+=(
+      # For gtk3 broadwayd
+      ${ lib.optionalString useGTK3Broadwayd ''--prefix PATH : "${gtk3.dev}/bin"''}
      # For gtk4-broadwayd
-      --prefix PATH : "${gtk4.dev}/bin"
+      ${ lib.optionalString useGTK3Broadwayd ''--prefix PATH : "${gtk4.dev}/bin"''}
      "''${gappsWrapperArgs[@]}"
    )
  '';
```

Then app can be used as `pkgs.cambalache` or 
```nix
pkgs.cambalache.override {
  # useGTK3Broadwayd = true;
  useGTK4Broadwayd = true;
}
``` 
Also, there are can be `cambalache-dev` added to `all-packages.nix` or dev (`cambalache.dev`) output created
