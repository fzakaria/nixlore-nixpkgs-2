From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: notes-up fails to build
Date: Tue, 06 Apr 2021 14:52:08 +0000
Message-ID: <118671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118671
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**


**To Reproduce**
Steps to reproduce the behavior:
```
[davidak@gaming:~/code/nixpkgs]$ nix run -f channel:nixos-unstable notes-up
builder for '/nix/store/i2m6a38g9d2jya35ndsvdiwcqvbanfnr-notes-up-2.0.2.drv' failed with exit code 1; last 10 log lines:
                                                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  /build/source/src/Services/WordWrapper.vala:34.48-34.96: warning: unhandled error `GLib.RegexError'
          WordWrapper.ending_whitespaces_regex = new Regex ("(\\s)+$", RegexCompileFlags.EXTENDED);
                                                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  /build/source/src/GranitePatches/SourceList.vala:1516.17-1516.33: warning: `Granite.Widgets.Utils.set_theming' has been deprecated since 5.5.0. Use 
  /build/source/src/GranitePatches/SourceList.vala:1516.62-1516.91: warning: `Granite.StyleClass.SOURCE_LIST' has been deprecated since 0.4.2. Use Granite.STYLE_CLASS_SOURCE_LIST
  /build/source/src/Widgets/Editor.vala:311.9-311.31: warning: `Gtk.Widget.override_font' has been deprecated since 3.16
  Command-line option `--thread` is deprecated and will be ignored
  Compilation failed: 1 error(s), 18 warning(s)
  ninja: build stopped: subcommand failed.
[0 built (1 failed), 16.5 MiB DL]
error: build of '/nix/store/i2m6a38g9d2jya35ndsvdiwcqvbanfnr-notes-up-2.0.2.drv' failed
```

**Expected behavior**
no fail

**Additional context**
it seem to be fixed upstream, but no new release it made yet https://github.com/Philip-Scott/Notes-up/issues/361

**Notify maintainers**
@worldofpeace 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.8, NixOS, 21.05pre279012.ad47284f8b0 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"home-manager-20.09, nixos-21.05pre281004.3d1a7716d7f, nixos-hardware, nixos-unstable-21.05pre281004.3d1a7716d7f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118671
