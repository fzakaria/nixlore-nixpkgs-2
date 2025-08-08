From: "codethief" <codethief@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nautilus doesn't know how to open files, unless launched from terminal first
Date: Fri, 08 Aug 2025 13:38:14 +0000
Message-ID: <177900.c3167947983@nixpkgs.nixlore.dev>
In-Reply-To: <177900@nixpkgs.nixlore.dev>
References: <177900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177900#issuecomment-3167947983
X-GitHub-Login: codethief
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not stale. I'm having the same issue.

I tried enabling [`services.xserver.updateDbusEnvironment`](https://nixos.org/manual/nixos/unstable/options.html#opt-services.xserver.updateDbusEnvironment) as per https://discourse.nixos.org/t/nautilus-not-working-properly-due-to-missing-path-in-dbus/38824/6 but that didn't do the trick, either.


**EDIT:** I finally managed to make things work by running `dbus-update-activation-environment` as part of `services.xserver.displayManager.sessionCommands` like [so](https://github.com/NixOS/nixpkgs/issues/177555#issuecomment-1895240117). Looks like the issue was that I'm using an `.xsession` file (see https://github.com/NixOS/nixpkgs/issues/174099#issuecomment-1201697954).
