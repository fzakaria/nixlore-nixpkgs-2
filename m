From: "heijligen" <heijligen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: add possibility to add command Line arguments
Date: Sun, 16 May 2021 16:13:23 +0000
Message-ID: <118360.c841838651@nixpkgs.nixlore.dev>
In-Reply-To: <118360@nixpkgs.nixlore.dev>
References: <118360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118360#issuecomment-841838651
X-GitHub-Login: heijligen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wayland is only a protocol. There is no central server component like the X Server. Each Compositor like Gnomes Mutter, Kdes Kwin or sway implement the server side of the wayland protocol. Tests would be needed for each one.

Beside that, this PR adds the possibility to pass any command line arguments to VS Code -> Electron -> Chromium and is not Wayland specific. So I see no need for testing an specific overrode VS Code. 

My personal intension behind this PR is to use the generic usable commandLineArgs attribute to pass the same arguments to the Chromium under VS Code I'm passing to my normal Chromium

/etc/nixos/configuration.nix:
```
[...]
chromium = (pkgs.chromium.override {
      commandLineArgs =
        "--enable-features=VaapiVideoDecoder,UseOzonePlatform " +
        "--enable-accelerated-video-decode " +
        "--ozone-platform=wayland " +
        "--enable-gpu-rasterization " +
        "--disable-sync-preferences " +
        "--force-dark-mode " +
        "--enable-native-notifications";
    });

vscode = (pkgs.vscode.override {
      commandLineArgs =
        "--enable-features=VaapiVideoDecoder,UseOzonePlatform " +
        "--enable-accelerated-video-decode " +
        "--ozone-platform=wayland " +
        "--enable-gpu-rasterization " +
        "--force-dark-mode " +
        "--enable-native-notifications";
    });
```
