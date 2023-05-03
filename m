From: "waot" <waot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: dotool
Date: Wed, 03 May 2023 08:33:34 +0000
Message-ID: <229625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229625
X-GitHub-Login: waot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Perhaps it would also require a module to set the correct permission for /dev/uinput?

---

dotool reads commands from stdin and simulates keyboard and pointer events. It works everywhere on Linux, including in X11, Wayland and TTYs.

**Metadata**

* homepage URL: https://git.sr.ht/~geb/dotool
* source URL: https://git.sr.ht/~geb/dotool/
* license: GPLv3
* platforms: unix, linux

## Permission

dotool requires permission to `/dev/uinput` to create the virtual input
devices, and a udev rule grants this to users in group input.

You could try:

    echo type hello | dotool

and if need be, you can run:

    sudo groupadd -f input
    sudo usermod -a -G input $USER

and re-login and trigger the udev rule or just reboot.

## Usage

See `dotool --help`, but this greets the world:

    echo 'type Sup, Lads!' | dotool

and this screams for three seconds:

    { echo keydown A; sleep 3; echo key H shift+1; } | dotool

There is an initial delay registering the virtual devices, but you can
keep writing commands to the same instance or use the daemon and client,
`dotoold` and `dotoolc`.

    dotoold &
    echo type super | dotoolc
    echo type speedy | dotoolc

## Keyboard Layouts

dotool will produce gobbledygook if your environment has assigned it a
different keyboard layout than it's simulating keycodes for.  You can
match them up with the environment variables `DOTOOL_XKB_LAYOUT` and
`DOTOOL_XKB_VARIANT`.

    echo type azerty | DOTOOL_XKB_LAYOUT=fr dotool

## Numen and Contact

dotool was written for [Numen](https://numenvoice.org), which has a
[chat on Matrix](https://matrix.to/#/#numen:matrix.org) you're welcome to join.

You can also send questions, thoughts or patches by composing an email to
[~geb/public-inbox@lists.sr.ht](https://lists.sr.ht/~geb/public-inbox).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229625
