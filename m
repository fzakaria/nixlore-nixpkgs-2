From: "johnjameswhitman" <johnjameswhitman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] spidermonkey_91: remove platform restriction
Date: Thu, 02 Jun 2022 00:42:11 +0000
Message-ID: <172376.c1144292702@nixpkgs.nixlore.dev>
In-Reply-To: <172376@nixpkgs.nixlore.dev>
References: <172376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172376#issuecomment-1144292702
X-GitHub-Login: johnjameswhitman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few quick notes from my end (happy to move this conversation elsewhere if that's preferred):
- I just realized that `libvirt` depends on `spidermonkey_78` so if we figure the issue out here for v91 might be worth replicating for v78.
- Spidermonkey is a transitive dependency for `libvirt` -- is there a good way to find out the path between the two? I tried `nix why-depends nixpkgs.libvirt nixpkgs.spidermonkey-78` but that seems to require building the package, which is blocking it.
- I tried to pull your branch and build `spidermonkey_91` on my local macbook and still got an error, but didn't have time to debug. I'll try and devote some more time to it tomorrow.

```shell
git clone -b spidermac --single-branch git@github.com:lostnet/nixpkgs.git
export NIXPKGS=~/path/to/cloned/nixpkgs
nix-env -f $NIXPKGS -iA spidermonkey_91
```

Which resulted in:
```
...
configurePhase completed in 33 seconds
building
running xcodebuild
error: no project found
builder for '/nix/store/rryspi9aacb12pxwvqxpjf1v44435kjf-spidermonkey-91.10.0.drv' failed with exit code 1
error: build of '/nix/store/rryspi9aacb12pxwvqxpjf1v44435kjf-spidermonkey-91.10.0.drv' failed
```
