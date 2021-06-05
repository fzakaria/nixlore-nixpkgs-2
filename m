From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] anbox: fixes and upgrades
Date: Sat, 05 Jun 2021 00:55:31 +0000
Message-ID: <125600.c855158060@nixpkgs.nixlore.dev>
In-Reply-To: <125600@nixpkgs.nixlore.dev>
References: <125600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125600#issuecomment-855158060
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could we not make a script that runs once after anbox is run to adb install applications?

Running once is... harder than it sounds. And doesn't handle removing apps.

The best bet actually would be to force the desired apps at the system level just like F-Droid here. Though I wonder how things act once a system app is removed. What happens with its data? With a normal Android app uninstall, the data goes away too.

Still, it's out of scope for these changes. The foundations are now here to work on more complex behaviours if desired.

I do not intend to work on fully nix-ifying the Anbox system config, it'd be hard for not enough benefits.

I think installing F-Droid here to allow you to *then* install apps you want, and have F-Droid managing updates is a good enough solution for what hopefully is a temporary problem. We don't want to rely on Android apps!
