From: "snicket2100" <snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualbox `VBoxManage unattended` broken on missing template file (Packaging problem)
Date: Sun, 09 Apr 2023 17:01:38 +0000
Message-ID: <112036.c1501170783@nixpkgs.nixlore.dev>
In-Reply-To: <112036@nixpkgs.nixlore.dev>
References: <112036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112036#issuecomment-1501170783
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still a problem as of `2e4c842b4f9a9e3b9ed75f97e052829f4e29ca13`.

The following overlay works around it btw:
```
  nixpkgs.overlays = [
    (self: super:
    {
      virtualbox = pkgs.virtualbox.overrideDerivation (oldAttrs: {
        postFixup = ''
          ln -s ../../libexec/virtualbox/UnattendedTemplates $out/share/virtualbox/UnattendedTemplates
        '';
      });
    })
  ];
```
