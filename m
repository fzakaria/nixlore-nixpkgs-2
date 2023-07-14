From: "propet" <propet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kingstvis: init at 3.6.1
Date: Fri, 14 Jul 2023 12:00:35 +0000
Message-ID: <243315.rc1263654109@nixpkgs.nixlore.dev>
In-Reply-To: <243315.rc1263005744@nixpkgs.nixlore.dev>
References: <243315@nixpkgs.nixlore.dev> <243315.rc1263005744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243315#discussion_r1263654109
X-GitHub-Login: propet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kingstvis/default.nix b/pkgs/applications/science/electronics/kingstvis/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +      sha256 = "sha256-WWLlUm7031E8v5EVobXpNo9sURh+S4aVfmhDlWjK7qA=";
> +    };
> +
> +    dontBuild = true;
> +    installPhase = ''
> +      cp -R . $out
> +    '';
> +  });

I'm not entirely sure how to accomplish this inlining, but I replaced the "mkDerivation" with a "fetchzip"

```nix
let
  name = "kingstvis";
  version = "3.6.1";
  src = fetchzip {
    url = "http://res.kingst.site/kfs/KingstVIS_v${version}.tar.gz";
    hash = "sha256-eZJ3RZWdmNx/El3Hh5kUf44pIwdvwOEkRysYBgUkS18=";
  };
in
buildFHSEnv {
  inherit name;

  extraInstallCommands = ''
    install -Dvm644 ${src}/Driver/99-Kingst.rules \
      $out/lib/udev/rules.d/99-Kingst.rules
  '';

  runScript = "${src}/KingstVIS";
```

Is something like that what you meant?
