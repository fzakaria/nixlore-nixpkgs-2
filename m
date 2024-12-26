From: "ento" <ento@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SUID sandbox helper breaks packages in Single User Installation
Date: Thu, 26 Dec 2024 04:11:01 +0000
Message-ID: <121694.c2562134812@nixpkgs.nixlore.dev>
In-Reply-To: <121694@nixpkgs.nixlore.dev>
References: <121694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121694#issuecomment-2562134812
X-GitHub-Login: ento
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Creating AppArmor profiles in `/etc/apparmor.d/` worked for me. Without these, Google Chrome wouldn't launch due to the same error from SUID sandbox helper after upgrading to Ubuntu 24.04 and Firefox would show a warning banner that said something like "some of Firefox’s security features may offer less protection" with a link to [this help article](https://support.mozilla.org/en-US/kb/install-firefox-linux?as=u&utm_source=inproduct#w_security-features-warning).

`/etc/apparmor.d/nix-firefox` for example:
```
abi <abi/4.0>,

include <tunables/global>

profile nix-firefox /nix/store/*-firefox-*/**/* flags=(default_allow) {
  userns,
}
```
