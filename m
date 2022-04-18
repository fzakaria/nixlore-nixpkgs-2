From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: josm: Scripting plugin clipboard fails with `IllegalAccessException`
Date: Mon, 18 Apr 2022 21:44:21 +0000
Message-ID: <169233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169233
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The [JOSM Scripting Plugin](https://gubaer.github.io/josm-scripting-plugin/) provides a simple [clipboard API](https://gubaer.github.io/josm-scripting-plugin/apidoc/modules/clipboard.html), but attempting to use it results in an `IllegalAccessException`. By cargo-culting from [an unrelated issue](https://bz.apache.org/bugzilla/show_bug.cgi?id=65300#c3) I’ve found the following workaround—

```nix
josm.override {
  extraJavaOpts = "--add-opens java.desktop/sun.awt.datatransfer=ALL-UNNAMED --add-opens java.desktop/sun.awt.X11=ALL-UNNAMED";
}
```

—but I don’t know what any of that means or what at appropriate solution would look like.

### Steps To Reproduce

In JOSM:

1. Enable the plugin via *Edit → Preferences → Plugins → scripting*.
2. Open *Scripting → Show scripting console*.
3. Run this example script:

    ```javascript
    var clipboard = require("clipboard");
    
    clipboard.text = "example";
    ```

### Expected behavior

No visible output, but the text `example` should now be on the clipboard; you can paste in any other application.

### Actual behavior

The following is displayed in a modal window and logged to stdout:

> Wrapped java.lang.IllegalAccessException: class org.mozilla.javascript.MemberBox cannot access class sun.awt.X11.XToolkit (in module java.desktop) because module java.desktop does not export sun.awt.X11 to unnamed module @100c5fc2 (jar:file:/home/user/.local/share/JOSM/plugins/scripting.jar!/js/[clipboard.js#53](https://github.com/Gubaer/josm-scripting-plugin/blob/ba71468caec30cdd135508832f79e26f949cc2fa/javascript/clipboard.js#L53))

### Notify maintainers

@rycee @sikmir

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.2, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.337053.2f06b87f64b, nixos-hardware"`
 - channels(user): `"home-manager-21.11, nixos-unstable-22.05pre369524.5181d5945ed, rust-overlay"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169233
