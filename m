From: "waltmck" <waltmck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: added patch for declarative extension installation
Date: Wed, 08 Apr 2026 05:52:57 +0000
Message-ID: <188086.c4204128868@nixpkgs.nixlore.dev>
In-Reply-To: <188086@nixpkgs.nixlore.dev>
References: <188086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188086#issuecomment-4204128868
X-GitHub-Login: waltmck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libredirect` unfortunately doesn't seem to work with Chromium. I tried creating a `test.html` file in `/etc/chromium/extensions` and running
```
LD_PRELOAD=/nix/store/037s2v235cfxd59v0gjqwrrwc4ymdssz-libredirect-0/lib/libredirect.so NIX_REDIRECTS="/usr/share/chromium/extensions=/etc/chromium/extensions" cat /usr/share/chromium/extensions/test.html
```

This worked, so `libredirect` is set up correctly. However, running
```
LD_PRELOAD=/nix/store/037s2v235cfxd59v0gjqwrrwc4ymdssz-libredirect-0/lib/libredirect.so NIX_REDIRECTS="/usr/share/chromium/extensions=/etc/chromium/extensions" chromium
```

and navigating to `file:///usr/share/chromium/extensions/test.html` gives `ERR_FILE_NOT_FOUND`. Additionally, I tried putting unpacked extensions in that folder and Chromium wasn't able to find them.
