From: "7FM" <7FM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Printer is not recognized when SANE is enabled
Date: Sat, 13 Aug 2022 09:59:50 +0000
Message-ID: <147217.c1214130697@nixpkgs.nixlore.dev>
In-Reply-To: <147217@nixpkgs.nixlore.dev>
References: <147217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147217#issuecomment-1214130697
X-GitHub-Login: 7FM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this was fixed, but incorrectly, in #176412. A fix to the fix is in #185700, it would be nice if people affected by this can test it.

Still works for me, tested printing & scanning with the following overlay:
```
sane-backends = prev.sane-backends.overrideAttrs (oldAttrs: rec {
  postInstall = builtins.replaceStrings
    ["mkdir -p $out/etc/udev/rules.d/"
     "./tools/sane-desc -m udev+hwdb -s doc/descriptions:doc/descriptions-external > $out/etc/udev/rules.d/49-libsane.rules || \\"
     "cp tools/udev/libsane.rules $out/etc/udev/rules.d/49-libsane.rules"]
    ["mkdir -p $out/etc/udev/rules.d/ $out/etc/udev/hwdb.d"
     "./tools/sane-desc -m udev+hwdb -s doc/descriptions:doc/descriptions-external > $out/etc/udev/rules.d/49-libsane.rules"
     "./tools/sane-desc -m udev+hwdb -s doc/descriptions -m hwdb > $out/etc/udev/hwdb.d/20-sane.hwdb"]
    oldAttrs.postInstall;
});
```
