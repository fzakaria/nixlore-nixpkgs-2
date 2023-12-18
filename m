From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd initrd decryption prompt times out after 90 seconds
Date: Mon, 18 Dec 2023 18:48:28 +0000
Message-ID: <250003.c1861320757@nixpkgs.nixlore.dev>
In-Reply-To: <250003@nixpkgs.nixlore.dev>
References: <250003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250003#issuecomment-1861320757
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Don't create custom `.device` units like that. Just order the zfs service against the mapper names, as I described above, instead of `/dev/disk/by-uuid` names. The LUKS logic is already taking care of finding disks by UUID if that's what you care about.

There isn't an option that could be turned on by default, because the disks required differ from system to system. The only common thing that *could* be done by default is ordering after `cryptsetup.target`, but as I said before, this breaks other setups that have LUKS devices *on the zpool*.
