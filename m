From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Meld displays nothing in right pane when comparing directories
Date: Sun, 13 Dec 2020 19:18:44 +0000
Message-ID: <106844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106844
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The `meld` command displays nothing in the right pane when comparing folders.
It was working fine until recently.
I'm not sure when I last used `meld`,
but I suspect the problem started sometime in the last few months.

**To Reproduce**
Steps to reproduce the behavior:

```
$ rm -rf a b
mkdir a
echo "hello" > a/hello.txt
mkdir b
echo "hello again" > b/hello.txt
meld a b
```

The contents of the `a` folder are displayed in the left pane,
but the right pane is empty.

**Expected behavior**

I expect the contents of the `a` folder to be displayed in the left pane,
and the contents of the `b` folder to be displayed in the right pane.

**Screenshots**

A screenshot is attached.

**Additional context**

Here is the output of the `meld` command.
```
$ meld a b
Traceback (most recent call last):
  File "/nix/store/aaxl1lylcpijq8ipfz35prpkm3i1fc5k-meld-3.21.0/lib/python3.8/site-packages/meld/ui/emblemcellrenderer.py", line 100, in do_render
    pixbuf = self._get_pixbuf(self.emblem_name, self._emblem_size)
  File "/nix/store/aaxl1l
![Screenshot_20201213_185732](https://user-images.githubusercontent.com/1899200/102021251-77c88f80-3d76-11eb-96f9-19eaebffcf30.png)
ylcpijq8ipfz35prpkm3i1fc5k-meld-3.21.0/lib/python3.8/site-packages/meld/ui/emblemcellrenderer.py", line 64, in _get_pixbuf
    pixbuf = icon_theme.load_icon(name, size, 0).copy()
gi.repository.GLib.Error: gtk-icon-theme-error-quark: Icon 'emblem-new' not present in theme breeze (0)
Traceback (most recent call last):
  File "/nix/store/aaxl1lylcpijq8ipfz35prpkm3i1fc5k-meld-3.21.0/lib/python3.8/site-packages/meld/ui/emblemcellrenderer.py", line 100, in do_render
    pixbuf = self._get_pixbuf(self.emblem_name, self._emblem_size)
  File "/nix/store/aaxl1lylcpijq8ipfz35prpkm3i1fc5k-meld-3.21.0/lib/python3.8/site-packages/meld/ui/emblemcellrenderer.py", line 64, in _get_pixbuf
    pixbuf = icon_theme.load_icon(name, size, 0).copy()
gi.repository.GLib.Error: gtk-icon-theme-error-quark: Icon 'emblem-new' not present in theme breeze (0)
cairo.Error: Context.restore() without matching Context.save()
```

**Notify maintainers**

@jtojnar
@mimame 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.80, NixOS, 20.09.2205.65c9cc79f1d (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(root): `"nixos-20.09.2205.65c9cc79f1d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: meld
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106844
