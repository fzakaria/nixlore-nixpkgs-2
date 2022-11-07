From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-terminal looks bad on cinnamon by default
Date: Mon, 07 Nov 2022 12:16:27 +0000
Message-ID: <200017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200017
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

(I decided to open an issue first so I can reference it in my PR easier)

Looks like this is because we are the only distribution that ships both mint-artwork (which makes mint-y the default GTK theme) and a vanilla gnome-terminal in cinnamon, this combination causes two issues:

- Grey text and black background, this makes text almost unreadable.
- Only one 'New Terminal' button in menu which means you cannot open tab and open window in the same menu.

(see the screenshot below)

It looks like Mint does not have such issue because they have a patched gnome-terminal, with modified background colors, font colors, theme variant, etc, I haven't found their git repo yet, so I fetched the tarball and generate the diff myself: https://github.com/bobby285271/gnome-terminal/commit/32355dd9c5b9414c22bc727e46d8ecbd578ef600

And... Debian does not have such issue because they shipped https://salsa.debian.org/gnome-team/gnome-terminal/-/blob/debian/master/debian/gnome-terminal.gsettings-override and did not shipped mint-artwork.

We probably want to at least override gnome-terminal with https://src.fedoraproject.org/rpms/gnome-terminal/blob/rawhide/f/org.gnome.Terminal.gschema.override, to make the terminal text readable by default? :thinking:

![](https://user-images.githubusercontent.com/20080233/200299388-d903e18e-c3bf-4bbf-b39c-a01d2c302c45.png)

### Steps To Reproduce

- services.xserver.desktopManager.cinnamon.enable with a fresh VM
- Open GNOME terminal

### Expected behavior

What Linux Mint behaves is basically what I expected.

### Notify maintainers

~~I am the maintainer of both mint-artwork and gnome-terminal~~

/cc @NixOS/gnome @mkg20001

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200017
