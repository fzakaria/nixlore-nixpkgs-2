From: "gotjoshua" <gotjoshua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vscode: remove wayland and ozone flags
Date: Wed, 31 May 2023 07:32:52 +0000
Message-ID: <235144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235144
X-GitHub-Login: gotjoshua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

comment out [the wayland flags ](https://github.com/NixOS/nixpkgs/blob/94116367482eeec4bd2c3a412a95a3a19dc7b040/pkgs/applications/editors/vscode/generic.nix#L120) as they appear to be not needed and lead to annoying warnings in the console:
```
Warning: 'ozone-platform-hint' is not in the list of known options, but still passed to Electron/Chromium.
Warning: 'enable-features' is not in the list of known options, but still passed to Electron/Chromium.
```

###### Things done

i ran the command without the flags on x86_64-linux system:  
`/nix/store/54yvgv30kzd15rs4f7h53gmaalq89lqn-vscode-1.78.2/bin/.code-wrapped`
which confirmed that the app launches fine without these flags and the warnings do not show up.
I also checked in gnome looking glass to confim that the window is a wayland window even without these flags.


investigated the history of the issue a bit:
VScode doesn't respect .config settings for electron ([apparently](https://wiki.hyprland.org/0.22.0beta/Getting-Started/Master-Tutorial/#force-apps-to-use-wayland))
At some point these flags seemed to be needed to avoid crashing and [were introduced here](https://github.com/NixOS/nixpkgs/pull/192659/files)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/235144
base-commit: 94116367482eeec4bd2c3a412a95a3a19dc7b040
