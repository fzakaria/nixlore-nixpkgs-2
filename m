From: "hoppla20" <hoppla20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VSCode opens empty file when using PCManFM
Date: Tue, 24 Nov 2020 11:33:34 +0000
Message-ID: <104759.c732873829@nixpkgs.nixlore.dev>
In-Reply-To: <104759@nixpkgs.nixlore.dev>
References: <104759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104759#issuecomment-732873829
X-GitHub-Login: hoppla20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I already tried to change
```nix
  desktopItem = makeDesktopItem {
      name = executableName;
      desktopName = longName;
      comment = "Code Editing. Redefined.";
      genericName = "Text Editor";
      exec = "${executableName} %F";
      icon = "code";
      startupNotify = "true";
      categories = "Utility;TextEditor;Development;IDE;";
      mimeType = "text/plain;inode/directory;";
      extraEntries = ''
        StartupWMClass=${shortName}
        Actions=new-empty-window;
        Keywords=vscode;

        [Desktop Action new-empty-window]
        Name=New Empty Window
        Exec=${executableName} --new-window %F
        Icon=code
      '';
    };
```
in pkgs/applications/editors/vscode/generic.nix to
```nix
  desktopItem = makeDesktopItem {
      name = executableName;
      desktopName = longName;
      comment = "Code Editing. Redefined.";
      genericName = "Text Editor";
      exec = "${executableName} %U";
      icon = "code";
      startupNotify = "true";
      categories = "Utility;TextEditor;Development;IDE;";
      mimeType = "text/plain;inode/directory;";
      extraEntries = ''
        StartupWMClass=${shortName}
        Actions=new-empty-window;
        Keywords=vscode;

        [Desktop Action new-empty-window]
        Name=New Empty Window
        Exec=${executableName} --new-window %F
        Icon=code
      '';
    };
```
(Notice the `exec` part in the desktop entry)

After I made this change and build it with `nix-env -f $NIXPKGS -iA vscode` (with NIXPKGS=<location of the changed nixpkgs directory>) VSCode would open files from PCManFM without issue. I also haven't seen any other bugs created by this.

I'm quite new to Nix and this is also my first issue, it would be really nice if you could tell me if I could have done something different or better.
