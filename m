From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildFHSEnv provides no security boundary for bottles
Date: Thu, 08 Jun 2023 06:32:47 +0000
Message-ID: <236590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236590
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The bottles is built with buildFHSEnv which uses bubblewrap under the hood. However [it doesn't not provide sandbox features as the Flatpak version](https://nixos.org/manual/nixpkgs/stable/#sec-fhs-environments) which also uses bubblewrap. The buildFHSEnv wrapper binds all directory under `/` which makes the file system isolation useless.

https://github.com/NixOS/nixpkgs/blob/2aef5cd131b49b9e39135a5734fd7e64ce8d8bec/pkgs/build-support/build-fhsenv-bubblewrap/default.nix#L161-L168

In addition, [I can't sandbox it with firejail since bubblewrap is used](https://github.com/netblue30/firejail/issues/2995). Now I feel that the bottles package in Nixpkgs is in a predicament: it still needs to download lots of binaries from Internet on startup but lack the sandbox feature the flatpak package provides and remove the possibility to do it in another way.

I thought the buildFHSEnv and the bottles package should expose some interfaces so that the users can tweak the bubblewrap args. It would be even better if it can work with the portal. I'm not sure if it's possible, maybe another choice is building a flatpak package and run it with flatpak.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Bottles and create a bottle which can't share user directory in the settings.
2. Run a program in the bottle and find that it can access the whole user directory.

### Expected behavior
It would be great if the nix package can works as the flatpak package.

### Notify maintainers

@Atemu @SuperSamus

---
GitHub: https://github.com/NixOS/nixpkgs/issues/236590
