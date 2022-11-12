From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: joplin-desktop: clicking on links does not open a browser
Date: Sat, 12 Nov 2022 17:24:20 +0000
Message-ID: <200833.c1312532664@nixpkgs.nixlore.dev>
In-Reply-To: <200833@nixpkgs.nixlore.dev>
References: <200833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200833#issuecomment-1312532664
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I ran joplin with strace and see that it uses `xdg-open`, which eventually invokes `/run/current-system/sw/bin/firefox` correctly, but firefox fails to start/open the link.

More data from strace:
```
248419 write(2, "XPCOMGlueLoad error for file /nix/store/qrcxzyb2xkq7qahylb36kx7mr8d83xg9-firefox-106.0.5/lib/firefox/libxul.so:\n/usr/lib/libssl3.so: version `NSS_3.80' not found (required by /nix/store/qrcxzyb2xkq7qahylb36kx7mr8d83xg9-firefox-106.0.5/lib/firefox/libxul.so)\n", 258) = -1 EBADF (Bad file descriptor)
[...]
248419 write(2, "Couldn't load XPCOM.\n", 21) = -1 EBADF (Bad file descriptor)
[...]
248419 exit_group(255)                  = ?
```
