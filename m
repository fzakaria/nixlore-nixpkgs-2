From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Tuxedo Control Center
Date: Tue, 25 Jan 2022 06:05:58 +0000
Message-ID: <135841.c1020842334@nixpkgs.nixlore.dev>
In-Reply-To: <135841@nixpkgs.nixlore.dev>
References: <135841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135841#issuecomment-1020842334
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@blitz Thanks for your response and fix.

I tried the new changes and it behaves as follows:
1. When I put `tuxedo-control-center` in `environment.systemPackages` in my configuration.nix it ends with the same error you said that should be sent upstream
2. when I build with `hardware.tuxedo-control-center.enable = true;` that error does not show up but instead  I get only:
```
/bin/sh: line 1: prime-select: command not found
/bin/sh: line 1: prime-supported: command not found
(node:37258) electron: The default of contextIsolation is deprecated and will be changing from false to true in a future release of Electron.  See https://github.com/electron/electron/issues/23506 for more information
```
And a blank Tuxedo Control Center shows up.

The same happens when I use https://github.com/blitz/tuxedo-nixos/#usage

My hardware us this https://www.tuxedocomputers.com/en/Linux-Hardware/Linux-Notebooks/15-16-inch/TUXEDO-Book-XA15-Gen10.tuxedo with max specs.

Edit: now it launches successfully using https://github.com/blitz/tuxedo-nixos/#usage I guess I had to kill the previous process

Now a review of the app:
- In the dashboard, Main Process Monitor is blurred and does not show the cpu fan, frequency or fan speed, fan profile is blurred as well
- In Profiles tab, fan speed is blurred in all profiles
- For all the blurred stuff there is a tooltip on mouseover, it says: "This feature is not supported on your model."
