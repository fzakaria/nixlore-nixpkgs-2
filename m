From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Mon, 18 Apr 2022 18:31:57 +0000
Message-ID: <161788.c1101637943@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1101637943
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Issue seems to be that the symlink on the desktop points to the wrong place, trying to launch calamares without any of the nixos patches or modules. I'll push the fix when I get to my computer. Also for reference, launching from the command line won't work with `pkexec` by default. I prefer to use `sudo calamares`, but `pkexec env DISPLAY=$DISPLAY XAUTHORITY=$XAUTHORITY calamares` will also work.

If we are running the app as root, that would explain why it is not visible to screen readers. Graphical apps should really not be run like that since it might cause [various other issues](https://askubuntu.com/questions/270006/why-should-users-never-use-normal-sudo-to-start-graphical-applications) as well. Looking at [pkexec source](https://gitlab.freedesktop.org/polkit/polkit/-/blob/56bde409579052c3c5c1f4372cd9c3782845b807/src/programs/pkexec.c#L470-481), it might not even work on Wayland.

Ideally, we would run the app as regular user and only `pkexec` the operations that require privileged access.
