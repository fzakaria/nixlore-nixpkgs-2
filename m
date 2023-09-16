From: "StillerHarpo" <StillerHarpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update in 23.11 broke mono font
Date: Sat, 16 Sep 2023 15:01:03 +0000
Message-ID: <255492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255492
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After an update the rendering of mono fonts are broken. I observed that in `alacritty` and `emacs`


### Steps To Reproduce
Use this flake
```nix
{
  inputs = {
    nixpkgs-broken.url = "github:NixOS/nixpkgs?rev=aeb09d5cce028001c65e9d17789760b4a9840547";
    nixpkgs.url = "github:NixOS/nixpkgs?rev=3d9d6b23f98bfe087d11c89acc95e7a2f2f4035a";
    home-manager-flake = {
      url = "github:nix-community/home-manager/release-23.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs = inputs@{ self, ... }:
    let homeConfig = {
          home.stateVersion = "23.05";
          programs.alacritty = {
            enable = true;
            settings = {
              font = {
                normal = {
                  family = "Iosevka Nerd Font Mono";
                  style = "Regular";
                };

                bold = {
                  family = "Iosevka Nerd Font Mono";
                  style = "Bold";
                };

                italic = {
                  family = "Iosevka Nerd Font Mono";
                  style = "Italic";
                };

        
        bold_italic = {
                  family = "Iosevka Nerd Font Mono";
                  style = "Bold Italic";
                };
              };
            };
          };
        };
        xserver = {
          enable = true;
          windowManager.i3.enable = true;
          displayManager = {
            defaultSession = "none+i3";
            autoLogin = {
              enable = true;
              user = "testuser";
            };
          };
        };
        testuser = {
          isNormalUser = true;
        };
    in
      {
        nixosConfigurations = {
          broken = inputs.nixpkgs-broken.lib.nixosSystem {
            modules = [
              inputs.home-manager-flake.nixosModules.home-manager
              ({ pkgs, lib, ... }: {
                environment.systemPackages = [ inputs.nixpkgs-broken.legacyPackages.x86_64-linux.alacritty ];
                users.users.testuser = testuser;
                fonts = {
                  fontDir.enable = true;
                  fonts = with inputs.nixpkgs-broken.legacyPackages.x86_64-linux; [ dejavu_fonts source-code-pro terminus_font nerdfonts];
                };
                home-manager.users.testuser = homeConfig;
                services.xserver = xserver;
                nixpkgs.hostPlatform = "x86_64-linux";
              })
            ];
          };
          works = inputs.nixpkgs.lib.nixosSystem {
            modules = [
              inputs.home-manager-flake.nixosModules.home-manager
              ({ pkgs, lib, ... }: {
                environment.systemPackages = [ pkgs.alacritty ];
                users.users.testuser = testuser;
                fonts = {
                  fontDir.enable = true;
                  fonts = with pkgs; [ dejavu_fonts source-code-pro terminus_font nerdfonts];
                };
                home-manager.users.testuser = homeConfig;
                services.xserver = xserver;
                nixpkgs.hostPlatform = "x86_64-linux";
              })
            ];
          };
        };
      };
}

```
Steps to reproduce the behavior:
1. build vm
2. press esc than alt+enter
3. execute alacritty from terminal 

### Expected behavior
The font should look correct after an update

### Screenshots
Before the update
![before](https://github.com/NixOS/nixpkgs/assets/25526706/266897cc-67b7-4efe-bd0e-6c2c0ee8116d)

After the update
![after](https://github.com/NixOS/nixpkgs/assets/25526706/5381f60a-5178-4ccc-a70e-4b926ebd0d08)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255492
