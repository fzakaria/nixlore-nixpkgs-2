From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrootd: fix plugin location using RPATH
Date: Fri, 18 Nov 2022 06:38:50 +0000
Message-ID: <200830.c1319609181@nixpkgs.nixlore.dev>
In-Reply-To: <200830@nixpkgs.nixlore.dev>
References: <200830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200830#issuecomment-1319609181
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the `readelf` executable from package `binutils`, the result of
```
readelf -d "$(nix path-info .#xrootd.bin)/bin"/* | grep RPATH
readelf -d "$(nix path-info .#xrootd.out)/lib"*/* | grep RPATH
```
is empty. (with only warnings that sub-directories like `systemd` and `tempfiles.d` aren't regular files)
