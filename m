From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS fails to build with latest kernel
Date: Mon, 17 Aug 2020 08:02:46 +0000
Message-ID: <91509.c674727609@nixpkgs.nixlore.dev>
In-Reply-To: <91509@nixpkgs.nixlore.dev>
References: <91509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91509#issuecomment-674727609
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you wanted a super stable experience that's nearly guaranteed to work, you'd be using the regular linuxPackages and not opt into _latest. I think on stable these don't even get updated when a new LTS kernel is available.

Compatibility with the latest linux kernel from the ZFS side is usually added pretty quickly after the -rcs have stabilised a bit, so at most it should take a backport on our side when the kernel is actually released.

The zfsStable/Unstable packages aren't really used anymore I think. I haven't seen them being used the past year.

The breakage should've been noticed when _latest was set to 5.7 though and the ZFS fix backported before _latest was updated. Afaict 5.7 was backported outside the regular PR process oddly. Backporting the addition of a newer version that way would be fine by me but at updating _latest should be handled with greater care IMO.

Another interesting thought that just crossed my mind would be making _latest evaluate to the latest linuxPackages that work with all of your external modules for a true Just Works^TM experience but I'm not sure how trivial that'd be and ideally everything would be kept compatible to begin with.
