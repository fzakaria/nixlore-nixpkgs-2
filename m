From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: luaPackages.vicious: Missing Dependencies
Date: Sat, 05 Feb 2022 14:01:46 +0000
Message-ID: <158245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158245
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Vicious is a widget library, and some of its widgets have dependencies on other programs to work. None of these dependencies are specified in the current package definition. Personally, I use the volume widget, which depends on `alsa-utils`. The widget, of course, does not work because `alsa-utils` is not specified as a runtime dependency.

### Steps To Reproduce

1. Add `luaPackages.vicious` as a Lua module for AwesomeWM:
`xsession.windowManager.awesome.luaModules = [ pkgs.luaPackages.vicious ]`
2. Try to use the volume widget in your AwesomeWM config.
3. It will not work.

### Expected behavior

The volume widget (and other widgets) should have their dependencies declared, and work properly.

### Notify maintainers

@makefu
@Mic92

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.94, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0pre20220124_0a70b37`
 - channels(root): `"nixos-21.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158245
