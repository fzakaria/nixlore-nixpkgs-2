From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: InfinityGhost/OpenTabletDriver
Date: Fri, 25 Dec 2020 22:56:45 +0000
Message-ID: <107544.c751297637@nixpkgs.nixlore.dev>
In-Reply-To: <107544@nixpkgs.nixlore.dev>
References: <107544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107544#issuecomment-751297637
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cidkidnix I tested your recipe in overlay and seems to work well. Still need to figure how to fix some of the following issues, though:

- Generate the `opentabletdriver-deps.nix` file automatically, so we can update this package without updating every dependency by hand
- Wrap the launcher script so the daemon is launched automatically (as it happens in the Debian package I think?). Or as an alternative, just start this as a systemd service (as the AUR package does)
- Generate the udev rules and copy it to the appropriate place. Alternatively we can just extract the udev file from the .deb package, but this involves some manual operation

Except for the first issue, for the other ones I think maybe it would be better to have a module (for example, `hardware.opentabletdriver`) so we could automatically enable the systemd service, set the udev rules and add the GUI to the `environment.systemPrograms`. This seems the cleanest way to fix those issues.
