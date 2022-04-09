From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starship prompt failing to build on MacOs
Date: Sat, 09 Apr 2022 17:07:46 +0000
Message-ID: <160876.c1094086836@nixpkgs.nixlore.dev>
In-Reply-To: <160876@nixpkgs.nixlore.dev>
References: <160876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160876#issuecomment-1094086836
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after the merge of rust 1.59, I tried updating starship to the latest version, and it breaks x86_64 darwin.
it needed a new framework, but the latest error is really puzzling to me
```
 = note: Undefined symbols for architecture x86_64:
            "_OBJC_CLASS_$_NSImage", referenced from:
                objc-class-ref in libmac_notification_sys-b1268c23b4664fa0.rlib(notify.o)
            "_LSCopyApplicationURLsForBundleIdentifier", referenced from:
                _setApplication in libmac_notification_sys-b1268c23b4664fa0.rlib(notify.o)
          ld: symbol(s) not found for architecture x86_64
```

https://github.com/NixOS/nixpkgs/pull/168014

I've checked and the mac-notification library has been updated recently. 
Wondering if this PR fixes issues for the aarch64-darwin folks ?
