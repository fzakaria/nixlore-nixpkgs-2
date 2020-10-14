From: "ranfdev" <ranfdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bad onlykey udev rule
Date: Wed, 14 Oct 2020 17:33:41 +0000
Message-ID: <100513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100513
X-GitHub-Login: ranfdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The onlykey udev rule in `modules/hardware/onlykey.udev` is different from the one available on the onlykey documentation here
https://docs.crp.to/linux.html
The onlykey isn't recognized using the udev rules currently available on the nixpkgs tree.  

I don't know why the two rules are completely different... Maybe there are two different versions of the onlykey out there using different hardware?

Anyway, my workaround to get the onlykey working:
add the correct udev rule manually, by using the `services.udev.extraRules` option in your configuration.nix
https://nixos.org/manual/nixos/stable/options.html#opt-services.udev.extraRules

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100513
