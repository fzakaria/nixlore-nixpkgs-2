From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Tests broken in master and staging
Date: Tue, 25 Aug 2020 13:08:50 +0000
Message-ID: <96197.c680014267@nixpkgs.nixlore.dev>
In-Reply-To: <96197@nixpkgs.nixlore.dev>
References: <96197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96197#issuecomment-680014267
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I have the failure as you describe (but on NixOS), but then when I checked the log (like you did) and ran `dmsetup` directly myself, I got the error and ldd then showed a library is missing. It did not show this during the `extra-utils` build.
```
$ nix-build nixos/release-small.nix -A nixos.tests.simple -K
...
$ cat /tmp/nix-build-extra-utils.drv-2/log
/nix/store/0bkyaqz81g7q7fjgdnddszjif44hb088-extra-utils/bin/dmsetup: symbol lookup error: /nix/store/0bkyaqz81g7q7fjgdnddszjif44hb088-extra-utils/bin/dmsetup: undefined symbol: dm_udev_create_cookie, version Base
$ ldd /nix/store/0bkyaqz81g7q7fjgdnddszjif44hb088-extra-utils/bin/dmsetup
...
```
