From: "theklaaa" <theklaaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gtk: input methods stop working for gtk apps after version 3.24.32 under wayland (sway)
Date: Tue, 10 May 2022 22:24:04 +0000
Message-ID: <172406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172406
X-GitHub-Login: theklaaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
An upstream change between version 3.24.31 and 3.24.32 modifies the build system, such that a file named `immodules.cache`, which is required for input method support, is no longer generated along with the build, which causes apps depending on gtk to no longer support text input via an IME.

### Steps To Reproduce
Steps to reproduce the behavior:
1. on current nixos unstable (`22.05pre372961.e10da1c7f54 (Quokka)`), start gedit using WAYLAND_DISPLAY=1
2. search for `text_input` in the resulting log. Only the global announcement event for the text_input_manager is present, and there are no further interactions.

### Expected behavior
The program requests `zwp_text_input_manager_v3.get_text_input` from the wayland compositor so that it can receive input via an input method.

### Additional context
i was perhaps a bit too quick and [reported this upstream](https://gitlab.gnome.org/GNOME/gtk/-/issues/4908), where I was told that managing this file is up to the package manager anyways. Subsequently, I have found out that there is some kind of mechanism for managing a custom version of this file via `i18n.inputMethod`, but I'm (a) not sure how to add wayland (text_input_v3) there, and (b) I think that having this work out of the box, at least on wayland, was probably a desirable feature? Either way, I'd be happy to hear more about this from someone who knows more about this.

I've just tested a patch where I simply run the missing invocation in postInstall, and this does actually fix the problem. If you think this approach is sensible, I'm happy to open a PR, but given the existing mechanisms I thought I'd ask first about how all this was intended.

The thing I've added to postInstall is just an invocation of `gtk-query-immodules-3.0` (it's not pretty, but enough for testing):

```
immodules_cache="''${out:?}/lib/gtk-3.0/3.0.0/immodules.cache"
GTK_PATH="''${out:?}/lib/gtk-3.0/3.0.0/immodules/" GTK_IM_MODULE_FILE="''${immodules_cache}" ''${dev:?}/bin/gtk-query-immodules-3.0 --update-cache
```

### Notify maintainers

@7c6f434c @bobby285271 @hedning @jtojnar @dasj19 @maxeaubrey 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.3, NixOS, 22.05 (Quokka), 22.05pre372961.e10da1c7f54`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172406
