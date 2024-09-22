From: "claes" <claes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kodi on flatpak show the wrong localtime
Date: Sun, 22 Sep 2024 09:27:27 +0000
Message-ID: <238386.c2366328434@nixpkgs.nixlore.dev>
In-Reply-To: <238386@nixpkgs.nixlore.dev>
References: <238386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238386#issuecomment-2366328434
X-GitHub-Login: claes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I think it does this too. But I think it does not address the problem that occurs on NixOS. If I start Kodi using the patched Flatpak like this

`./result/bin/flatpak run tv.kodi.Kodi 
`
and then 

```
$ result/bin/flatpak enter $(pidof /app/lib/kodi/kodi.bin) bash
bash-5.2$ echo $TZDIR
/etc/zoneinfo
bash-5.2$ ls $TZDIR
ls: cannot access '/etc/zoneinfo': No such file or directory
```

We can see that TZDIR, as passed into the Flatpak sandbox by NixOS is not present in the sandbox

When asking date for current time in my current timezone first without timzone and then with my timezone, I can see it differs. But when passing a path inside the sandbox that exists there, it works

```
bash-5.2$ date
Sun Sep 22 11:24:34 CEST 2024
bash-5.2$ TZ=CET date
Sun Sep 22 09:24:29 CET 2024
bash-5.2$ TZDIR=/usr/share/zoneinfo TZ=CET date
Sun Sep 22 11:24:37 CEST 2024
```
I think this happens because date comment attempts to access timezone files in TZDIR=/etc/zoneinfo which is not mounted into the sandbox. I would have assumed the original Flatpak patch attempted to do that, but it does something else. So I think the original patch is not addressing the issue that occurs in NixOS. I don't know what it does actually
