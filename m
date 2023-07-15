From: "HumbabaTheTerribleCoder" <HumbabaTheTerribleCoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightdm-mini-greeter not starting none+bspwm session
Date: Sat, 15 Jul 2023 17:15:09 +0000
Message-ID: <108289.c1636830340@nixpkgs.nixlore.dev>
In-Reply-To: <108289@nixpkgs.nixlore.dev>
References: <108289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108289#issuecomment-1636830340
X-GitHub-Login: HumbabaTheTerribleCoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wanted to confirm that @wheelie-turner's solution is working for me with lighdm's tiny greeter and using awesomewm - just to help with any searches out there.

My config file entry:

```
services.xserver.displayManager = {
      defaultSession = "default";
      session = [
        {
          manage = "desktop";
          name = "default";
          start = ''exec awesome'';
        }
      ];
      lightdm = {
        enable = true;
        greeters = {
          gtk.enable = false; #not sure if necessary, but it's true by default
          tiny.enable = true;
        };
      };
};
```
