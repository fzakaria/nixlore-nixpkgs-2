From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox Guest Additions screen resizing not working with VMSVGA since recent update
Date: Mon, 27 Nov 2023 17:08:53 +0000
Message-ID: <243671.c1828269198@nixpkgs.nixlore.dev>
In-Reply-To: <243671@nixpkgs.nixlore.dev>
References: <243671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243671#issuecomment-1828269198
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nixos-rebuild` is complaining about the single quote after `getExe`.

Oh, on which channel are you?  The functions `getExe` and `getExe'` are actually two different functions with exactly these names (the single quote is just part of the function name of the second function).

But: `getExe'` is quite new and not available in NixOS 23.05.

You can replace the offending line with this one, which should have the same outcome (not tested!):

```nix
PATH=${path}:$PATH  ${virtualboxGuestAdditions}/bin/VBoxClient --vmsvga
```
