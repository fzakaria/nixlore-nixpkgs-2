From: "ipoupaille" <ipoupaille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kodi on flatpak show the wrong localtime
Date: Sun, 18 Jun 2023 09:41:48 +0000
Message-ID: <238386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238386
X-GitHub-Login: ipoupaille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The time in kodi home page is always shown in UTC.
Kodi seem to use TZ env variable to configure the desired timezone (https://github.com/xbmc/xbmc/blob/8f774d10a07b14de5dd9f9984c4e77058bc4e185/xbmc/platform/posix/PosixTimezone.cpp#L190)
I tried in a bash shell inside container
> flatpak enter $(pidof kodi.bin) bash
>date
=> Sun Jun 18 11:31:13 CEST 2023
OK => CEST is 2h more than UTC
> TZ=CET date
=> Sun Jun 18 09:31:42 CET 2023
KO => should be Sun Jun 18 **11**:31:42 CE**S**T 2023
> TZ=CEST date
=> Sun Jun 18 09:31:45 CEST 2023
KO => should be Sun Jun 18 **11**:31:45 CE**S**T 2023

I tried those commands in another flatpak container (firefox), and the result is the same.
I tried it in kodi flatpak with another OS (ubuntu 22.04), and all the commands are working correctly (date in desired timezone)
I tried it directly on nixos, and the date is correctly shown with TZ=CET, but not with TZ=CEST.
I tried it directly on ubuntu 22.04, and all the commands are working correctly 

My nixos channel is https://nixos.org/channels/nixos-23.05

---
GitHub: https://github.com/NixOS/nixpkgs/issues/238386
