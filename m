From: "claes" <claes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kodi on flatpak show the wrong localtime
Date: Sun, 22 Sep 2024 07:57:16 +0000
Message-ID: <238386.c2365887418@nixpkgs.nixlore.dev>
In-Reply-To: <238386@nixpkgs.nixlore.dev>
References: <238386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238386#issuecomment-2365887418
X-GitHub-Login: claes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this! 

When running Kodi using the patched nixpkgs Flatpak, I don't get the expected effect. I am not sure why. I see that the original Flatpak fix attempts to use TZDIR to do some ro-bind with bubblewrap but I don't see that argument when I look at the output of ps so perhaps the issue is in the original Flatpak fix. 

I find this part of the Flatpak fix strange 

https://github.com/swick/flatpak/blob/7c8a81f08908019bbf69358de199748a9bcb29e3/common/flatpak-run.c#L1614

 "--ro-bind", tzdir, "/usr/share/zoneinfo",
 
If I understand it right, it attempts to mount the TZDIR directory below  /usr/share/zoneinfo
But with TZDIR set, applications will try to look under TZDIR under the value of TZDIR not under /usr/share/zoneinfo

So unless I misunderstand something I think the original Flatpak fix may not work as intended (which would not be a nixpkgs problem but affect nixpkgs)
