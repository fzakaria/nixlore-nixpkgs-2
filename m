From: "ahayzen" <ahayzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GUI applications (eg gedit and vscode) do not use same cursor theme as host
Date: Sun, 24 Oct 2021 17:25:20 +0000
Message-ID: <142764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142764
X-GitHub-Login: ahayzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When using nix GUI applications the mouse cursor is not the same as the host system.

### Steps To Reproduce

1. Install nix on Ubuntu 20.04 via https://nixos.wiki/wiki/Nix_Installation_Guide#Single-user_install or with Ubuntu 21.10 by using `apt install nix-bin`
2. Then install eg `pkgs.gnome.gedit` or `pkgs.vscode`
3. Open one of the apps and notice that the cursor is not the same as the host

### Expected behavior

I expected at step 3 for the mouse cursor to be Adwaita like my system.

### Screenshots

Gedit - nix

![image](https://user-images.githubusercontent.com/3669750/138605453-42a7c70a-82a3-493d-94dc-6037c9cc254b.png)

Gedit - flatpak

![image](https://user-images.githubusercontent.com/3669750/138605489-e81df582-cc65-4578-ae08-8372e597ce84.png)

VSCode - nix

![image](https://user-images.githubusercontent.com/3669750/138605261-d3699f4a-a410-41aa-84e4-1ad78d914a1f.png)

VSCode - snap

![image](https://user-images.githubusercontent.com/3669750/138605284-e8b7d9d1-53d1-4f7f-bd82-6ef16e5743d3.png)



### Additional context

Do i need to configure the gtk or xcursor somewhere ? I've tried installing the apps with `nix-env` directly and also via `home-manager`. I have also then tried installing `pkgs.gnome.adwaita-icon-theme` and using the following configuration in `home.nix` but that doesn't appear to help.

```
  xsession.pointerCursor = { 
    package = pkgs.gnome.adwaita-icon-theme;
    name = "Adwaita";
  };
```

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.0-38-generic, Ubuntu, 20.04.3 LTS (Focal Fossa)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(andrew): `"home-manager, nixpkgs-21.11pre324835.1cab3e231b4"`
 - nixpkgs: `/home/andrew/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142764
