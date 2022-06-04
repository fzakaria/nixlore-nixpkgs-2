From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atomEnv: remove pointless GConf dependency
Date: Sat, 04 Jun 2022 08:30:30 +0000
Message-ID: <166084.c1146567896@nixpkgs.nixlore.dev>
In-Reply-To: <166084@nixpkgs.nixlore.dev>
References: <166084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166084#issuecomment-1146567896
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did run this nixpkgs-review command:

`nixpkgs-review pr 166084 -P obsidian -P azuredatastudio -P termius -P morgen -P teams -P todoist-electron -P vscode -P code -P vscode-fhs -P vscode-fhsWithPackages -P vscode-with-extensions -P vscode-utils -P vscode-extensions`

because I was having trouble with unfree packages causing nixpkgs-review to give up.

Result of `nixpkgs-review pr 166084` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  17 packages marked as broken and skipped:

- atom-beta
- authy
- binance
- clockify
- electron_10
- electron_11
- electron_12
- electron_13
- electron_14
- electron_9
- etcher
- hyper-haskell
- markmind
- obinskit
- pocket-casts
- pomotroid
- teleprompter

  37 packages built:

- atom
- bitwarden
- blockbench-electron
- deltachat-desktop
- electron
- electron_15
- electron_16
- electron_17
- element-desktop
- element-desktop-wayland
- freetube
- hakuneko
- indigenous-desktop
- jitsi-meet-electron
- kodestudio
- logseq
- marp
- mattermost-desktop
- micropad
- nix-tour
- schildichat-desktop
- schildichat-desktop-wayland
- sharedown
- sidequest
- simplenote
- stretchly
- super-productivity
- thedesk
- threema-desktop
- trilium-desktop
- tutanota-desktop
- uivonim
- vieb
- vscodium
- vscodium-fhs
- whalebird
- wire-desktop

I tried running all apps:

- [x] atom
- [x] bitwarden
- [x] blockbench-electron
- [x] deltachat-desktop (settings button broken?)
- [x] electron
- [ ] electron_15 -> N/A
- [ ] electron_16 -> N/A
- [ ] electron_17 -> N/A
- [x] element-desktop
- [ ] element-desktop-wayland -> ?
- [x] freetube
- [x] hakuneko
- [x] indigenous-desktop
- [x] jitsi-meet-electron
- [ ] kodestudio -> /nix/store/4yclzs8k7vrh36n897r4q45cy1nr0qzz-kodestudio-17.1/bin/../kodestudio: error while loading shared libraries: libgtk-x11-2.0.so.0: cannot open shared object file: No such file or directory
- [x] logseq
- [ ] marp -> Marp: error while loading shared libraries: libgconf-2.so.4: cannot open shared object file: No such file or directory
- [x] mattermost-desktop
- [x] micropad
- [x] nix-tour
- [x] schildichat-desktop
- [ ] schildichat-desktop-wayland -> ?
- [x] sharedown
- [x] sidequest
- [x] simplenote
- [x] stretchly
- [x] super-productivity
- [x] thedesk
- [x] threema-desktop
- [x] trilium-desktop
- [x] tutanota-desktop
- [ ] uivonim -> Error launching app: Unable to find Electron app at /nix/store/n15lfjc11cal2lhn9ydxk7fx8iy4nsld-uivonim-unstable-2021-05-24/libexec/uivonim/node_modules/uivonim/build/main/main.js. Cannot find module '/nix/store/n15lfjc11cal2lhn9ydxk7fx8iy4nsld-uivonim-unstable-2021-05-24/libexec/uivonim/node_modules/uivonim/build/main/main.js' Require stack: - /nix/store/g1jrxvr450xaxnsyrgzc637kd7fmq7x0-electron-18.1.0/lib/electron/resources/default_app.asar/main.js
- [x] vieb
- [x] vscodium
- [ ] vscodium-fhs -> ?
- [x] whalebird
- [x] wire-desktop

It seems like `kodestudio` and `marp` still depend on something gtk2. All others launch or crash with an unrelated error.

A checkmark means that the app launched successfully, no checkmark means that it crashed, or I didn't know how to launch it.
