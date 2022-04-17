From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zoom-us: 5.9.6.2225 -> 5.10.0.2450
Date: Sun, 17 Apr 2022 03:44:40 +0000
Message-ID: <166085.c1100796830@nixpkgs.nixlore.dev>
In-Reply-To: <166085@nixpkgs.nixlore.dev>
References: <166085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166085#issuecomment-1100796830
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
pactl: symbol lookup error: /nix/store/q29bwjibv9gi9n86203s38n0577w09sx-glibc-2.33-117/lib/libpthread.so.0: undefined symbol: __libc_siglongjmp, version GLIBC_PRIVATE
```

Is your system `pactl` using glibc 3.34 with a zoom using 3.33 (or other way around)?  Since pactl is from PATH, when launched from our wrapper that sets LD_LIBRARY_PATH maybe that's causing `pactl` to pickup the wrong glibc?

One solution I hinted at earlier is to plumb into our zoom wrapper the needed utilities--normally I'd encourage this in name of making the program self-contained (and not fragile w.r.t. depending on (uncontrolled) system requirements), but we want to make it work nicely for folks not using pulseaudio (esp as things seem to move to pipewire!)?

Anyway if you're seeing the glibc symbol error and both zoom and pactl use the same glibc (for this, just checking each via `nix-store -qR $(readlink -f $(which pactl))|grep glibc` or so should be enough, same for `zoom-us`) that's definitely strange.

I'll see about testing the zoommtg support here, just for another point.

----

EDIT: I reproduced the glibc error by using zoom from this PR, which is based on a "master" from before glibc 3.34, which causes the problem because of the mismatch (and wrappers use of LD_LIBRARY_PATH propagating to spawned children, etc.).

Now however zoom-us 5.10 seems to crash on launch, maybe something related to GPU but haven't chased it down.  Boo.  But maybe checking how it works with matching glibc's will help you get a better result?
