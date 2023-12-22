From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: some xfce panel plugins don't work unless defined in systemPackages
Date: Fri, 22 Dec 2023 13:29:59 +0000
Message-ID: <89302.c1867691205@nixpkgs.nixlore.dev>
In-Reply-To: <89302@nixpkgs.nixlore.dev>
References: <89302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89302#issuecomment-1867691205
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue: it is not only an issue related to home-manager. It occurs only when you configure these packages in the following manner:
```nix
  users.users.athena = {
    isNormalUser = true;
    description = "athena";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
      xfce.xfce4-cpugraph-plugin
      xfce.xfce4-docklike-plugin
      xfce.xfce4-genmon-plugin
      xfce.xfce4-pulseaudio-plugin
      xfce.xfce4-settings
      xfce.xfce4-whiskermenu-plugin
    ];
  };
```
As already mentioned, they work only if installed by:
```nix
  environment.systemPackages = with pkgs; [
    xfce.xfce4-cpugraph-plugin
    xfce.xfce4-docklike-plugin
    xfce.xfce4-genmon-plugin
    xfce.xfce4-pulseaudio-plugin
    xfce.xfce4-settings
    xfce.xfce4-whiskermenu-plugin
  ];
```
Could it be some XFCE plugins like the one listed in these comments have been packaged in a wrong manner?

@bobby285271 @romildo @muscaln what do you think?
