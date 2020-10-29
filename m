From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: digikam is broken on release-20.09
Date: Thu, 29 Oct 2020 17:33:21 +0000
Message-ID: <98879.c718908793@nixpkgs.nixlore.dev>
In-Reply-To: <98879@nixpkgs.nixlore.dev>
References: <98879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98879#issuecomment-718908793
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kmail in NixOS 20.09 has a similar problem. The main executable `.kmail-wrapped` is linked against qt-5.15 and but the installed plugins are for Qt 5.12. NixOS upgrades always have Qt related surprises. This is the weirdest one yet.

```bash
$ ldd  /nix/store/*-kmail-20.08.1/bin/.kmail-wrapped | grep Qt5Core
        libQt5Core.so.5 => /nix/store/5rqsaf7in0xx44ky97alz7q62y2bdb35-qtbase-5.15.0/lib/libQt5Core.so.5 (0x00007fc42d974000)
$ ls /nix/store/*-kmail-20.08.1/lib
libkmailprivate.so.5  libkmailprivate.so.5.15.1  qt-5.12.7
```
