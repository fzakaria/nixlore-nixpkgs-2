From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QA ISO images
Date: Sun, 11 Oct 2020 00:56:25 +0000
Message-ID: <99648.c706632469@nixpkgs.nixlore.dev>
In-Reply-To: <99648@nixpkgs.nixlore.dev>
References: <99648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99648#issuecomment-706632469
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So here are the last few items that need testing in the plasma5 image, I seemed to have missed these from @davidak review:

- [ ] Printing
- [ ] Keyboard layout configuration
- [ ] Desktop Keyring
- [ ] User Switching

The points that had **needs instructions**, I will try to link to Plasma docs:
* https://docs.kde.org/index.php?language=en&package=kde-workspace
* https://docs.kde.org/stable5/en/kde-workspace/plasma-desktop/index.html

and add `Instructions` to some of the sections below.

#### Printing
Printing must work in release-blocking desktops on at least one printer available to those performing validation testing.

####  Keyboard layout configuration
If a particular keyboard layout has been configured for the system, that keyboard layout must be used:
  * When unlocking encrypted storage volumes during boot
  * When logging in at a console
  * When logging in via the default login manager for a release-blocking desktop
  * After logging in to a release-blocking desktop, if the user account does not have its own keyboard layout configuration for that desktop (if there is such a user/desktop-specific configuration, it must be used when that user logs in to that desktop)

This one is kinda complex and probably does require an install to verify.
There are keymap tests https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/keymap.nix, but these aren't for how keymaps are handled in plasma5 or gnome. So you can cross off `When logging in at console` because that is validated automatically.

This is how you configure your keymap in nixos:
```nix
console.keyMap = "dvorkak";
services.xserver = {
  layout = "us";
  xkbVariant = "dvorak";
};
```

that's an example for us+dvorak.

In addition to this, a user can configure their layout without those options from `systemsettings` in `plasma` and `gnome-control-center` in `gnome`. The third point `When logging in via the default login manager for a release-blocking desktop` is actually **very** important and I've actually seen this regress in some places. It would look like "I configured dvorak", "but at display-manager it's colemak" or whatever layout. But in the actual desktop it's the configured layout.

I hope this is helpful and let me know if you have any other questions.

#### Desktop Keyring
Saving passwords to and retrieving passwords from the default keyring must work for all release-blocking desktops.

#### Instructions
In plasma they use `kwallet`:
- https://docs.kde.org/stable5/en/kdeutils/kwallet5/index.html

Using the `kwallet` application should suffice.

The way I usually test this is by using `networkmanager` and creating a new connection and using `store only for this user`, which should be default IIRC. I believe on an installed system the default wallet will be created from your login credentials, so you **shouldn't** have to create it. As for in the ISO, there is a default password but it is **empty**, so I'm wondering if this is going to work.

In gnome they use `gnome-keyring`:
- https://wiki.gnome.org/Projects/GnomeKeyring/

Opening `seahorse` and checking if the `Login` keyring is created
**and** unlocked. If it isn't unlocked this means the PAM module is broken somehow.

You can also test this with `networkmanager` like how I mentioned above.

#### User Switching
User switching must work using the mechanisms offered (if any) by all release-blocking desktops in their default configuration.

#### Instructions 
This is best tested on an installed system with `users.users` creating a secondary user, and then using the `switch user` dialog. I know in `gnome` you can create a user imperatively (I know terrifying). I've never looked if you could do that in Plasma on NixOS, but it should be there.
