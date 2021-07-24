From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: Settings - About: NixOS logo missing
Date: Sat, 24 Jul 2021 03:55:09 +0000
Message-ID: <101221.c885995114@nixpkgs.nixlore.dev>
In-Reply-To: <101221@nixpkgs.nixlore.dev>
References: <101221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101221#issuecomment-885995114
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is reproducible when setting:

`documentation.doc.enable = false;`

or

`documentation.nixos.enable = false;`

which makes sense

```
    (mkIf cfg.nixos.enable {
      system.build.manual = manual;

      environment.systemPackages = []
        ++ optional cfg.man.enable manual.manpages
        ++ optionals cfg.doc.enable ([ manual.manualHTML nixos-help ]
           ++ optionals config.services.xserver.enable [ pkgs.nixos-icons ]);

      services.getty.helpLine = mkIf cfg.doc.enable (
          "\nRun 'nixos-help' for the NixOS manual."
      );
    })
```
