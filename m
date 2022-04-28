From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Thu, 28 Apr 2022 17:18:35 +0000
Message-ID: <161788.c1112462253@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1112462253
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I tested all of the partition types successfully [...] everything should be fine now.

Very good!

Now the GNOME ISO starts like this:

![Screenshot from 2022-04-28 18-58-41](https://user-images.githubusercontent.com/91113/165805532-6e2205cd-4fe1-45bd-a6b1-84bd5619f56b.png)

(Plasma works)

Also the keyboard does not work anymore. I can't input anything after boot (works in the boot menu). (Also works with Plasma ISO)

Another UX problem is this screen:

![Screenshot from 2022-04-28 18-53-28](https://user-images.githubusercontent.com/91113/165805751-07bc505d-8f50-4579-9109-191336c55b7d.png)

It can stay for quiet a while on low-end hardware and impatient people read it and are confused what they have to do or what they have done wrong (could look like an error message).

Maybe we have to separate the graphical ISOs more from `installation-cd-base.nix` so that this text only appear on non-graphical installer ISOs. If we can't get rid of this screen, we could have a text "the desktop is starting...".

We can `boot.plymouth.enable = true;` to hide the boot text, but i'm not sure if that would be controversial. The text could help with errors... i would like to enable it in every desktop config by default. That is another project to improve UX in NixOS.
