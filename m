From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop-1.11.33 crashes on startup with Wayland
Date: Wed, 20 Dec 2023 08:28:02 +0000
Message-ID: <238416.c1864057602@nixpkgs.nixlore.dev>
In-Reply-To: <238416@nixpkgs.nixlore.dev>
References: <238416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238416#issuecomment-1864057602
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct, sorry, got lazy yesterday, let me add more detail like my previous comment.

I saw that the develop branch of element-desktop is using Electron v28. So I tested with it, and it works pretty well!


| Electron Version | Is NIXOS_OZONE_WL=1 set? | Was --use-gl=desktop passed? | Does it work?                                                        |
|------------------|--------------------------|------------------------------|----------------------------------------------------------------------|
| 28.0.0           | Yes                      | Yes                          | No, no screen                                                        |
| "                | Yes                      | No                           | No, no screen                                                        |
| "                | No                       | Yes                          | Yes (!)                                                                  |
| "                | No                       | No                           | Yes (!)                                                                  |
| 27.1.3           | Yes                      | Yes                          | No, no screen                                                        |
| "                | Yes                      | No                           | No, no screen                                                        |
| "                | No                       | Yes                          | No, no screen |
| "                | No                       | No                           | No, no screen                                                        |
| 26.3.0           | Yes                      | Yes                          | No, no screen                                                        |
| "                | Yes                      | No                           | No, no screen                                                        |
| "                | No                       | Yes                          | Sort of, screen renders but much input latency and visual flickering |
| "                | No                       | No                           | No, no screen                                                        |


* Video Driver: Nvidia (535.146.02)
* Compositor: Hyprland (ef445093f9fbd9a41a91914ef45e6499b3afa54d)

```nix
...
      home.packages = [
        (edge.element-desktop.override {electron = pkgs.electron_28;})
      ];
...
```
