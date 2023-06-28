From: "BenediktBroich" <BenediktBroich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cartridges: init at 2.0.4
Date: Wed, 28 Jun 2023 14:15:06 +0000
Message-ID: <234486.rc1245285927@nixpkgs.nixlore.dev>
In-Reply-To: <234486.patch.15259fffeb0c@nixpkgs.nixlore.dev>
References: <234486@nixpkgs.nixlore.dev> <234486.patch.15259fffeb0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234486#discussion_r1245285927
X-GitHub-Login: BenediktBroich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cartridges/default.nix b/pkgs/applications/misc/cartridges/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +        You can sort and hide games or download cover art from SteamGridDB.
> +      '';
> +      homepage = "https://apps.gnome.org/app/hu.kramo.Cartridges/";
> +      license = licenses.gpl3Plus;
> +      maintainers = [maintainers.getchoo];
> +      platforms = platforms.linux;
> +    };
> +  }

```suggestion
{ blueprint-compiler
, desktop-file-utils
, fetchFromGitHub
, fetchFromGitLab
, gobject-introspection
, lib
, libadwaita
, meson
, ninja
, python3
, stdenv
, testers
, wrapGAppsHook4
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "cartridges";
  version = "1.5.4";

  src = fetchFromGitHub {
    owner = "kra-mo";
    repo = "cartridges";
    rev = "v${finalAttrs.version}";
    sha256 = "sha256-pOGsuhsBZTFcq+1xsHXtBabV8i9pQw3w6UJnVE3EihM=";
  };

  buildInputs = [
    gobject-introspection
    libadwaita
    (python3.withPackages (p: with p; [
      pillow
      pygobject3
      pyyaml
      requests
    ]))
  ];

  nativeBuildInputs = [
    blueprint-compiler
    desktop-file-utils
    meson
    ninja
    wrapGAppsHook4
  ];

  passthru.tests.version = testers.testVersion {
    package = finalAttrs.finalPackage;
  };

  meta = with lib; {
    description = "A GTK4 + Libadwaita game launcher";
    longDescription = ''
      A simple game launcher for all of your games.
      It has support for importing games from Steam, Lutris, Heroic
      and more with no login necessary.
      You can sort and hide games or download cover art from SteamGridDB.
    '';
    homepage = "https://apps.gnome.org/app/hu.kramo.Cartridges";
    license = licenses.gpl3Plus;
    maintainers = with maintainers; [ benediktbroich getchoo ];
    platforms = platforms.unix;
  };
})
```
