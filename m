From: "dcarosone" <dcarosone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ups: add options for essential config files
Date: Mon, 11 Dec 2023 03:09:38 +0000
Message-ID: <213006.c1849255372@nixpkgs.nixlore.dev>
In-Reply-To: <213006@nixpkgs.nixlore.dev>
References: <213006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213006#issuecomment-1849255372
X-GitHub-Login: dcarosone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, step 1 (the minimal migration) is done successfully.  Other than ups specifics and agenix secrets stuff, the only real difference to your example was

```nix
      upsmon = "primary";
```

based on the manpage, though my existing config had "master" there, too.  I assume either is valid for compat, but chose to use the better modern term encouraged by the documentation.

In terms of generated output differences, in `upsmon.conf`:
* some timeout related options are missing (and were surely defaults and irrelevant).
* There's an added NOTIFYCMD, which I can only assume will be mostly harmless
* NOTIFYCMD and SHUTDOWNCMD now have nix store paths; cool
* and there was previosly a `POWERDOWNFLAG /etc/killpower` that's now gone. Looking at the docs, it was probably not doing anything, I assume NixOS's shutdown doesn't look at this flag by default.
