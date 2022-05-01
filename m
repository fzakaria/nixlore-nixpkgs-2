From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Sun, 01 May 2022 22:26:56 +0000
Message-ID: <161788.c1114352659@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1114352659
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Did those options appear after you used the installer?

I think they are there for every physical disk and try to boot in BIOS mode. So nothing we can do.

I wiped the 1TB disk (not even partition table) and removed the 500GB disk from the system. BIOS options look like this:

![signal-2022-05-02-000619](https://user-images.githubusercontent.com/91113/166166827-a13c74e8-298f-48e5-b991-90abbc20f611.jpeg)

Then i installed a UEFI system:

![signal-2022-05-02-001341](https://user-images.githubusercontent.com/91113/166166836-745d5aae-f16d-4282-82ed-e3d17ba8e957.jpeg)

I think that's OK for now since it probably was like this forever.

> Fixed the issue with swap on LUKS. Uploaded new ISOs with the fix

I successfully tested it with BIOS and UEFI.

One polishing thing that you could do now when time permits, or after the merge:

When choosing "no desktop", there are still many desktop system related things in the config like sound, printing, network-manager (?). Also auto-login is added when enabled, but it does nothing, but that should be expected.
