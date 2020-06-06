From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: meld: Crash when closing inner tab
Date: Sat, 06 Jun 2020 23:31:28 +0000
Message-ID: <89707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89707
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Meld crashes when closing an inner window.
```
Gtk:ERROR:../gtk/gtkwidget.c:5579:gtk_widget_unrealize: assertion failed: (!widget->priv->mapped)
Bail out! Gtk:ERROR:../gtk/gtkwidget.c:5579:gtk_widget_unrealize: assertion failed: (!widget->priv->mapped)
Aborted (core dumped)
```

**To Reproduce**
Steps to reproduce the behavior:
1. mkdir /tmp/folder1 && echo "1" > /tmp/folder1/file.txt
2. mkdir /tmp/folder2 && echo "2" > /tmp/folder2/file.txt
3. meld /tmp/folder1 /tmp/folder2
4. open file.txt in meld
5. close file.txt comparission in meld

**Expected behavior**
no crash

**Additional context**
Add any other context about the problem here.

**Notify maintainers**
@jtojnar @mimame

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.43, NixOS, 20.03.2059.05a32d8e771 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.5`
 - channels(asbachb): `""`
 - channels(root): `"nixos-20.03.2059.05a32d8e771, nixos-19.09-19.09.2510.2f9bafaca90, nixos-unstable-20.09pre228204.467ce5a9f45"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89707
