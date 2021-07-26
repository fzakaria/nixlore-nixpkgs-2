From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{startx,xserver,sx}: make it possible to use both a gui dm
Date: Mon, 26 Jul 2021 07:19:51 +0000
Message-ID: <131416.r714517959@nixpkgs.nixlore.dev>
In-Reply-To: <131416@nixpkgs.nixlore.dev>
References: <131416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131416#pullrequestreview-714517959
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand this right, @kreyken wants to do something like this:

```nix
{
  services.xserver = {
    enable = true;
    desktopManager.xfce.enable = true;
    displayManager.lightdm.enable = false;
    displayManager.gdm.enable = true;
  };
}
```

this works with this patch, but enabling both startx and a generic display manager doesn't:

```nix
{
  services.xserver = {
    enable = true;
    displayManager.startx.enable = true;
    displayManager.lightdm.enable = true;
    desktopManager.xfce.enable = true;
  };
}
```

this results in `display-manager.service` being masked and unusable.

Another problem is that now if you don't enable a display manager:

```nix
{
  services.xserver = {
    enable = true;
    desktopManager.xfce.enable = true;
    displayManager.lightdm.enable = false;
  };
}
```

the evaluation fails with a not very explicative error:

```
error: The option `services.xserver.displayManager.job.execCmd' is used but not defined.
(use '--show-trace' to show detailed location information)
```

so, you should add an assertion to check that at least one display manager has been configured.
