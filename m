From: "b-m-f" <b-m-f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow unlocking of keyring from greetd
Date: Sun, 30 Jul 2023 14:23:12 +0000
Message-ID: <246197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246197
X-GitHub-Login: b-m-f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both [LightDM](https://github.com/NixOS/nixpkgs/blob/51ba3f1ac9b5225112ceadf3473af0a2ba63ffea/nixos/modules/services/x11/display-managers/lightdm.nix#L275) and [GDM](https://github.com/NixOS/nixpkgs/blob/51ba3f1ac9b5225112ceadf3473af0a2ba63ffea/nixos/modules/services/x11/display-managers/gdm.nix#L314) include the login module where a keyring can be unlocked, for example by setting `
 security.pam.services.login.enableGnomeKeyring = true; `.

I suggest adding the following:
```

text = ''
auth      substack      login
account   include       login
password  substack      login
session   include       login
'';
```
to 
https://github.com/NixOS/nixpkgs/blob/d3a6adc9b6f11e260da168714ad8dcc938621610/nixos/modules/services/display-managers/greetd.nix#L59

and maybe hide them behind a boolean?

Maybe someone with more knowledge of the PAM system could give some feedback on this, as I am not sure if there could be negative or unforeseen consequences lurking.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246197
