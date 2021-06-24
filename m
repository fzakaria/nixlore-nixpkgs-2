From: "Icy-Thought" <Icy-Thought@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox-Developer-Edition-bin (Version: 90.0b6): wrong wmclass & icon + add option to launch in Private Window
Date: Thu, 24 Jun 2021 00:05:47 +0000
Message-ID: <127968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127968
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Firefox Developer Edition using the wrong `wmclass` (firefox) which is causing the browser to use Firefox stable icon rather than the official Firefox DevEdition icon (Gnome).

Also there happens to be a missing common launch option, "Open a New Private Window", for Firefox developer edition, not certain if the same applies to the other variants provided in this repository.

**To Reproduce**
Steps to reproduce the behavior:
1. Add `firefox-devedition-bin` to `configuration.nix`.
2. `sudo nixos-rebuild switch`
3. Reboot.
4. Launch Firefox and observe the icon behaviour.
5. `alt+F2` -> run command `lg` -> windows tab.
6. Right-click on Firefox DevEdition icon from Application Launcher and notice the missing option.

**Expected behavior**
1. Firefox Developer Edition using the correct `wmclass` and using the correct Firefox Developer Edition icon.
2. An alternative launch option, "Open a New Private Window", to prevent restoring the several windows waiting to be launched while being able to browse freely.

**Screenshots**
![firefox](https://user-images.githubusercontent.com/53710398/123180900-7f3ac500-d48c-11eb-952f-f76f62e386ee.png)
![image](https://user-images.githubusercontent.com/53710398/123180902-819d1f00-d48c-11eb-87be-c76d4545e2ab.png)

Alternative launch option:
![Screenshot_from_2021-06-24_01-55-43](https://user-images.githubusercontent.com/53710398/123182671-338a1a80-d490-11eb-87ec-780d6b2544cf.png)

**Additional context**
@jtojnar was able to find a [solution](https://github.com/NixOS/nixpkgs/blob/9ebc740e96ae89d77617ca704475e72403822cdd/pkgs/applications/networking/browsers/palemoon/default.nix#L195-L198) which had been implemented in the past to resolve a similar issue for the Pale Moon browser.

**Notify maintainers**

Since you are the last two people who have pushed forward the recent updates for Firefox DevEdition I've chosen to ping you, @adisbladis & @FlorianFranzen, to hopefully resolve the issue.

**Metadata**
```
❯ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/lp90qhw19dcp79cnlicjg09llgh7dzsz-bash-interactive-4.4-p23-dev
copying path '/nix/store/lp90qhw19dcp79cnlicjg09llgh7dzsz-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.11-xanmod1-cacule, NixOS, 21.11pre296557.33d42ad7cf2 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - channels(sirius): `""`
 - channels(root): `"home-manager, nixos-21.11pre296557.33d42ad7cf2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127968
