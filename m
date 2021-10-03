From: "JasonWoof" <JasonWoof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docs say lustrate "won't touch", but it duplicates
Date: Sun, 03 Oct 2021 15:16:10 +0000
Message-ID: <140385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140385
X-GitHub-Login: JasonWoof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Nixos is awesome! It took me a few tries to get it installed though, so I'm hoping we can improve the docs a bit.

The docs here: https://nixos.org/manual/nixos/unstable/

say this:

    [...] NixOS lustrate process will not touch:
    [...]
    [...] Any file or directory listed in /etc/NIXOS_LUSTRATE (one per line)

This is the only part in the whole docs I could find that says what /etc/NIXOS_LUSTRATE does, and it's not true.

I was stuck with an unbootable system for a while because of this.

I figured it'd be great if the install process didn't touch my home directory, so I added it to /etc/NIXOS_LUSTRATE

But instead of leaving my home directory alone (like the docs said) it tried to duplicate my home directory (from /etc/old-root/home/jasonwoof to /home/jasonwoof) and ran out of disk space which made the install fail, and my system unbootable.

I'm hoping somebody can update the docs to say what lustrate actually does (duplicate). Please include an explanation of what it does to hard links, permissions, and special file types, etc.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140385
