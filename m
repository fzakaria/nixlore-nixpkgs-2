From: "StillerHarpo" <StillerHarpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update in 23.11 broke mono font
Date: Tue, 19 Sep 2023 18:46:54 +0000
Message-ID: <255492.c1726300019@nixpkgs.nixlore.dev>
In-Reply-To: <255492@nixpkgs.nixlore.dev>
References: <255492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255492#issuecomment-1726300019
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed them. I now wrote a nixos tests which reproduces the issue. Maybe something is leaking from my host. But shouldn't than the works test also fail.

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
        xserver = pkgs: {
          enable = true;
          windowManager.i3 = {
            enable = true;
            configFile = pkgs.writeText "config" "exec alacritty";
          };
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
        testScript = ''
         machine.wait_for_x()
         machine.wait_for_file("/home/testuser/.Xauthority")
         # this is somehow needed for machine.wait_for_window
         machine.succeed("xauth merge /home/testuser/.Xauthority")
         machine.sleep(3)
         machine.screenshot("alacritty")
      '';
    in
      {

        checks = {
          broken = (import "${inputs.nixpkgs-broken}/nixos/lib" { }).runTest {
            name = "broken";
            nodes.broken = { pkgs, lib, ... }: {
              imports = [inputs.home-manager-flake.nixosModules.home-manager];
              environment.systemPackages = [ pkgs.alacritty ];
              users.users.testuser = testuser;
              fonts = {
                fontDir.enable = true;
                fonts = with pkgs; [ dejavu_fonts source-code-pro terminus_font nerdfonts];
              };
              home-manager.users.testuser = homeConfig;
              services.xserver = xserver pkgs;
              nixpkgs.hostPlatform = "x86_64-linux";
            };
            inherit testScript;
            hostPkgs = inputs.nixpkgs-broken.legacyPackages.x86_64-linux;
          };
          works = (import "${inputs.nixpkgs}/nixos/lib" { }).runTest {
            name = "works";
            nodes.works = { pkgs, lib, ... }: {
              imports = [inputs.home-manager-flake.nixosModules.home-manager];
              environment.systemPackages = [ pkgs.alacritty ];
              users.users.testuser = testuser;
              fonts = {
                fontDir.enable = true;
                fonts = with pkgs; [ dejavu_fonts source-code-pro terminus_font nerdfonts];
              };
              home-manager.users.testuser = homeConfig;
              services.xserver = xserver pkgs;
              nixpkgs.hostPlatform = "x86_64-linux";
            };
            inherit testScript;
            hostPkgs = inputs.nixpkgs-broken.legacyPackages.x86_64-linux;
          };
        };
      };
}
```
![broken](https://github.com/NixOS/nixpkgs/assets/25526706/51be8530-7a5d-4366-824d-5150819afe67)
![works](https://github.com/NixOS/nixpkgs/assets/25526706/b988d1a8-6f20-4e47-b48f-f8d7e72c195d)
