From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: staruml: No GSettings Schemas are installed on the system
Date: Thu, 10 Feb 2022 04:51:31 +0000
Message-ID: <158888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158888
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When attempting to do various actions in Staruml, such as export to PDF, the application crashes with the message "No GSettings schemas are installed on the system."

Reading into the NixOS wiki, I tried to follow the steps outlined here: https://nixos.wiki/wiki/Packaging/Quirks_and_Caveats for the GLib GIO message, however it was unsuccessful. (Added `wrapGAppsHook` to the `nativeBuildInputs`, trying to build led to an "invalid ELF header" error.)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install staruml on a non-GNOME system (using `nix-shell -p staruml` in this case)
2. Run staruml using `staruml`
3. Attempt to export a diagram to PDF
4. Experience crash

### Expected behavior
The application should successfully export to PDF

### Screenshots
![image](https://user-images.githubusercontent.com/22727114/153336227-fd8f30ed-3c9e-4ef6-afd8-df27638715f3.png)

### Notify maintainers
@siraben (Though not officially listed as a maintainer, saw you were involved with maintaining the package in the past).

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.4, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0pre20220127_558c4ee`
 - nixpkgs: `/nix/store/pi099gbqmvjaqk6d77c9r9g08mm70w8b-source`
```

My Nixpkgs revision is `c5051e2b5fe9fab43a64f0e0d06b62c81a890b90`, if I've read my `flake.lock` correctly.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158888
