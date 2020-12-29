From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash-completion: can't be unpacked/built on macOS because of filenames
Date: Tue, 29 Dec 2020 00:35:23 +0000
Message-ID: <107768.c751906052@nixpkgs.nixlore.dev>
In-Reply-To: <107768@nixpkgs.nixlore.dev>
References: <107768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107768#issuecomment-751906052
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@scop

In short, NixOS builds packages in a sandbox to make packages more reproducible, usually build system sandbox issues aren't relevant to upstream, so they aren't reported, but if you are interested in that, I'm willing to provide more details. In short, sandbox blocks network access and makes sure only derivations that the derivation requires are visible.

Here is test output: https://gist.github.com/xfix/4239c96f6a4e81e4d97b3340e092ed57

In summary (failing tests):

- `TestChsh` - attempts to access `/etc/shells` which doesn't exist in sandbox.

- `TestEtherWake` - attempts to access MAC addresses, sandbox environment only has localhost available which doesn't have a MAC address.

- `TestIfDown`, `TestIfup` - it's using `_configured_interfaces` (https://github.com/scop/bash-completion/blob/fa21b5cecc0ef5885f9eb41abbefcee2b59b258c/bash_completion#L1013) and gets nothing because NixOS is not supported by this function. NixOS doesn't provide `ifup` or `ifdown` commands.

- `TestIfStat` - I think that one is my fault, `iproute` should be added to `checkInputs` to make `ifstat` available.

- `TestIperf`, `TestIperf3`, `TestNethogs`, `TestUnitIpAddresses` - I think that one is my fault, I probably should add `nettools` to `checkinputs` to make `ifconfig` available.

- `TestLs` - No user in build sandbox has a valid home.

- `TestScreen` - There are no termcap/terminfo files in build sandbox.

- `TestService` - systemd is not accessible in build sandbox.

- `TestTime` - I don't know why does this fail. This one is weird...

- `TestUnitExpand`, `TestUnitExpandTildeByRef` - Some sort of weird confusion about home location, I don't know, may look into it later. Either way, it's probably an issue on our side.
