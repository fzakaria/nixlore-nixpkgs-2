From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplip missing modules.
Date: Wed, 07 Apr 2021 17:44:06 +0000
Message-ID: <114051.c815101816@nixpkgs.nixlore.dev>
In-Reply-To: <114051@nixpkgs.nixlore.dev>
References: <114051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114051#issuecomment-815101816
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The situation is weird because when I check `${hplip}/share/hplip/setup.py` which is called eventually by `/bin/hp-setup`, I see the following python paths inserted by our build:

```
   '/nix/store/f47n9sfv7k32rgnyc3alq1vz80bpmbgh-hplip-3.20.11/lib/python3.8/site-packages'
   '/nix/store/650lc4vklxjlyblahyv1j1mllfkvqkwr-python3.8-Pillow-8.1.1/lib/python3.8/site-packages'
   '/nix/store/25bwzszvxf4dxrl77qjjrgwvwx763jr1-python3.8-olefile-0.46/lib/python3.8/site-packages'
   '/nix/store/93ih2qsmk3ncq8ndcc4bpymijx4lc3h8-python3.8-pygobject-3.38.0/lib/python3.8/site-packages'
   '/nix/store/z6165p02ikwcisna3v3fbx64x312shvb-python3.8-reportlab-3.5.59/lib/python3.8/site-packages'
   '/nix/store/i8mg05sws19a76aj58qaqg4x7fga0nyr-python3.8-sip-4.19.24/lib/python3.8/site-packages'
   '/nix/store/svf7plwq1pgj1njm0qgp6lv1v8s9ibpm-python3.8-dbus-python-1.2.16/lib/python3.8/site-packages'
   '/nix/store/9zdlh7cv13pnrrnhyfj6q4mrc7y50bn0-python3.8-PyQt5-5.15.2/lib/python3.8/site-packages'
   '/nix/store/53i9pspavs2h86a46s1zvlr1p3l475xl-python3.8-enum-compat-0.0.3/lib/python3.8/site-packages'
```

And it includes `sip` I think...
