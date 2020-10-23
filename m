From: "andreisergiu98" <andreisergiu98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam doesn't detect Xbox controllers when already running
Date: Fri, 23 Oct 2020 09:12:36 +0000
Message-ID: <101281.c715212682@nixpkgs.nixlore.dev>
In-Reply-To: <101281@nixpkgs.nixlore.dev>
References: <101281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101281#issuecomment-715212682
X-GitHub-Login: andreisergiu98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This might be an upstream problem with xow, have you tried using it on a non NixOS system?

Yes, i have another system with Arch and it's working fine there. Steam detects controller connections even when it's already running.

> You might also want to try enabling xow using the NixOS module instead of writing a custom service:

That's what i tried at first, but xow wouldn't start, the service was hanging in an `inactive (dead)` state. And I think it might be because when importing the service from the package, nix is creating a symlink to the service and it might cause some issues.

Also I did some more tests with xow and controllers are working fine, `jstest`, `evtest`, this website https://gamepad-tester.com everywhere it works as expected, even Stardew Valley is able to detect them, but not Steam (well unless i restart it with controllers connected, then they are detected and working).

> I also maintain xpadneo (a kernel driver for Xbox controllers) and I don't have this problem with Steam. Maybe try to test if there's still a problem on your system with xpadneo?

It's really weird, I am able to pair them, xpadneo detects them, but they are totally unresponsive, everywhere. I uninstalled xow, and removed the wireless dongle when i tested this.

Since xow it's working fine in browser with https://gamepad-tester.com and with some games, then udev rules should be fine , right? 
I would say it's an upstream issue with Steam, but it's working fine on Arch, so there might be some issues with some libs?
