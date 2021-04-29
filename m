From: "michojel" <michojel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssm-agent: use the fixed lsb-release instead of workarounds
Date: Thu, 29 Apr 2021 15:00:30 +0000
Message-ID: <120938.c829311311@nixpkgs.nixlore.dev>
In-Reply-To: <120938@nixpkgs.nixlore.dev>
References: <120938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120938#issuecomment-829311311
X-GitHub-Login: michojel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW so far the megasync looks to be failing with this change:
```
install flags: SHELL=/nix/store/68c5b0h2w2ab57sbas1b4m073ik8hlm5-bash-4.4-p23/bin/bash gsettingsschemadir=/nix/store/z1lsymqa84l03x1app45gvd93zn2xnd9-megasync-4.4.0.0/share/gsettings-schemas/megasync-4.4.0.0/glib-2.0/schemas/ gsettingsschemadir=/nix/store
/z1lsymqa84l03x1app45gvd93zn2xnd9-megasync-4.4.0.0/share/gsettings-schemas/megasync-4.4.0.0/glib-2.0/schemas/ install
cd MEGASync/ && ( test -e Makefile || /nix/store/ifmn4kf92fbmdigf7pyqd602gc99hznm-qtbase-5.15.2-dev/bin/qmake -o Makefile /build/source/src/MEGASync/MEGASync.pro CONFIG+=release ) && make -f Makefile install
make[1]: Entering directory '/build/source/src/MEGASync'
/nix/store/ifmn4kf92fbmdigf7pyqd602gc99hznm-qtbase-5.15.2-dev/bin/qmake -install qinstall -exe megasync /nix/store/z1lsymqa84l03x1app45gvd93zn2xnd9-megasync-4.4.0.0/bin/megasync
strip /nix/store/z1lsymqa84l03x1app45gvd93zn2xnd9-megasync-4.4.0.0/bin/megasync
lsb_release -ds > /build/source/src/MEGASync/platform/linux/data/distro
make[1]: *** [Makefile:9375: install_distro] Error 3
make[1]: Leaving directory '/build/source/src/MEGASync'
make: *** [Makefile:59: sub-MEGASync-install_subtargets] Error 2
```
Is there something I can help with?
