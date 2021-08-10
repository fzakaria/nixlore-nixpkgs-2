From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Opening an editor window for replying to a message in Evolution mail reboots my machine
Date: Tue, 10 Aug 2021 19:14:16 +0000
Message-ID: <133414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133414
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I received an email message from a friend today. I tried to reply to it by selecting a relevant part of the message and clicking "Group Reply" in [Evolution](https://wiki.gnome.org/Apps/Evolution), and my machine did a hard reboot. I tried 2 more times, and it hard rebooted both times.

I tried clicking "Group Reply" on a different message, and it worked fine. I tried doing it on the "problematic" message without selecting any text, and it worked fine too.

Then I managed somehow to reply to the "problematic" message after selecting the relevant text. After that i experimented a bit more, and sometimes the reply editor window would open, but I got my machine hard rebooted 2 more times by performing the same action.

I am on NixOS 21.05 with Linux 5.10.57-hardened1.

Any help with debugging this behaviour will be appreciated.

### Steps To Reproduce
1. I launch Evolution,
2. I select a certain text in a certain message,
3. I click "Group Reply".

### Expected behavior
Should not reboot.

### Screenshots

### Additional context
1. After submitting this issue, i experimented again. Using the same message and the same selected text, i clicked "Group Reply", and it worked. I closed the window and clicked "Group Reply" again, and it worked again. I closed the window and clicked just "Reply", and my machine hard rebooted.
2. This all happened on Xorg, I could not reproduce the issue on Wayland.
3. I experimented more, and found out that i can reproduce the hard reboot more reliably by rapidly double-clicking on "Group Reply". This way i could reproduce it without selecting any text, and also on a different message.
4. After removing `"intel"` from `services.xserver.videoDrivers`, I could not reproduce the issue.

### Notify maintainers

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.57-hardened1, NixOS, 21.05.2362.b09c989b82f (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(alexey): `""`
 - channels(root): `"nixos-21.05.2362.b09c989b82f"`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/133414
