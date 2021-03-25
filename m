From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Signal Desktop faulty version potentially causing data loss
Date: Thu, 25 Mar 2021 03:30:54 +0000
Message-ID: <108772.c806337688@nixpkgs.nixlore.dev>
In-Reply-To: <108772@nixpkgs.nixlore.dev>
References: <108772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108772#issuecomment-806337688
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just got hit by a similar issue by moving from Archlinux (encrypted database) to NixOS (non encrypted database).

After many things, the easiest fix to ensure proper functionalities IMHO is installing:
```
pkgs.signal-desktop.override {
  gtk3 = pkgs.gtk3.override { trackerSupport = false; };
}
```

This will disable tracker3 and prevent SQLite to be loaded in the process which will replace SQLCipher and cause the SQLite3 API to be the original one (i.e. non-encrypted) and cause many issues down the road I guess.

That might not fix everything though :upside_down_face: 

Opened a PR: https://github.com/NixOS/nixpkgs/pull/117555
