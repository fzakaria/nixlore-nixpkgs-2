From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Autologin on sddm plasmawayland crashes on start
Date: Fri, 14 Jan 2022 05:23:39 +0000
Message-ID: <152726.c1012786266@nixpkgs.nixlore.dev>
In-Reply-To: <152726@nixpkgs.nixlore.dev>
References: <152726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152726#issuecomment-1012786266
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems SDDM bug, try this config:

``` 
  services.xserver.displayManager = {
    # sddm.enable = true;
    lightdm.enable = true;
    defaultSession = "plasmawayland";
    autoLogin.user = "user";
  };
```
