From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `/run/wrappers` not mounted when `boot.initrd.systemd.enable = true`
Date: Fri, 21 Jul 2023 23:48:06 +0000
Message-ID: <244737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244737
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When I set `boot.initrd.system.enable = true`, `/run/wrappers` doesn't get mounted nor does it get populated with the suid wrappers.

This makes `su`, `sudo` and `doas` unusable.

I'm not sure if anything else from the activation script is not working / running either.

### Steps To Reproduce

All I did was enable the mentioned systemd in initrd option on a system running NixOS 23.05, run `nixos-rebuild boot` and then reboot.

### Expected behavior

I expected `/run/wrappers` to be mounted, to have a `bin` symlink and for `sudo`, `su` and `doas` to work.

### Additional context

My NixOS configuration is extensive/complex and I do have local modifications in `nixpkgs`, so it's not inconceivable that it is related to something I'm not doing right.

### Notify maintainers

cc @ElvishJerricco 

Not sure if I should cc someone else, perhaps @ElvishJerricco knows.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244737
