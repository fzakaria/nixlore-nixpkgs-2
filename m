From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A list of packages that grep for "python2"
Date: Thu, 09 Dec 2021 11:04:29 +0000
Message-ID: <148779.c989747148@nixpkgs.nixlore.dev>
In-Reply-To: <148779@nixpkgs.nixlore.dev>
References: <148779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148779#issuecomment-989747148
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't *break* packages, packages that still require Python 2 *are* already broken. They might still work, but they may depend on libraries with security vulnerabilities. Any update to the dependencies may break stuff on the other end, and this is causing additional maintenance burden we do not want to bear anymore. So doing nothing won't guarantee that things keep working, unless you interpret "do nothing" as "pin some old nixpkgs".

------

Regarding `cjdns`, the community looks pretty dead and appears to have moved on. Nevertheless, Fedora lists it as [Python 3 only](https://fedora.portingdb.xyz/pkg/cjdns/), with links to relevant issues, so it should be patchable.

For `nimPackages.python` on the other hand, it appears to be Python 2 only with no path forward. (Upstream repo explicitly states "Compatible with Python 1.5[!] to 2.7" and the last commit was four years ago.) I fear that it will have to be removed from nixpkgs, sooner or later. I did a quick check and the only reverse dependency I could find was `nimPackages.spry`, which is already broken.
