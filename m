From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsflash: 2.3.1 -> 3.0.2
Date: Sat, 25 Nov 2023 10:39:14 +0000
Message-ID: <258567.c1826277369@nixpkgs.nixlore.dev>
In-Reply-To: <258567@nixpkgs.nixlore.dev>
References: <258567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258567#issuecomment-1826277369
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it starts and seems to work fine, but it prints:
> 
> ```
> 23:20:55 - ERROR - Failed to set background message: Portal request failed: org.freedesktop.portal.Error.NotAllowed: Only sandboxed applications can set background status (news_flash_gtk::app:2501)
> ```
> 
> no idea about it.

My guess is that's coming from support for that [GNOME 44 feature](https://linuxiac.com/gnome-background-apps/) which well... works ONLY (idk who and why decided that) with Flatpak and maybe snap(?). We can probably ignore it or patch it out so it doesn't attempt to use that api.
