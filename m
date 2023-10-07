From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Enable networkd by default
Date: Sat, 07 Oct 2023 15:32:10 +0000
Message-ID: <202488.c1751739566@nixpkgs.nixlore.dev>
In-Reply-To: <202488@nixpkgs.nixlore.dev>
References: <202488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202488#issuecomment-1751739566
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> _switching doesn't work_: this is a known issue and I don't think it's something we should invest much effort into improving (though it might be worth detecting this and cancelling a switch).

Yes, detecting and cancelling would help if there aren't plans to support it. It's not only an issue for release (where as you say, a reboot is expected) but also in case users want to make the switch sometime before or after the release. The issue with a required reboot isn't _one_ reboot, but the potentially many reboots and loss-of-connectivity events that come with troubleshooting the switch to networkd.

> _services on port 53_: these problems are exposed by many of the tests, which is why I put a big checklist in the description and some discussion on here about what the best way to deal with that is.

:+1: I don't see a dnsmasq test there but I can find or make one. It seems adding `--bind-interfaces` to dnsmasq options is the generally accepted way to make it play nicely with resolved (and I found this to work).
