From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-firmware: 20230809 -> unstable-2023-09-16
Date: Mon, 18 Sep 2023 13:15:00 +0000
Message-ID: <255869.c1723387434@nixpkgs.nixlore.dev>
In-Reply-To: <255869@nixpkgs.nixlore.dev>
References: <255869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255869#issuecomment-1723387434
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nor is mentioning the fact that you committed it seemingly without review.

It was coordinated on Matrix, as it included a security hotfix for then-just-announced [AMD "Inception" vulnerability](https://www.tomshardware.com/news/amd-inception-vulnerability-affects-zen-3-and-4), which is also why we can't go back to the latest tag easily.

> What really worries me right now is: Did we also break stable users? https://github.com/NixOS/nixpkgs/commit/9034b46dc4c7596a87ab837bb8a07ef2d887e8c7

Given you're the first person to report this in over a month of this version being in nixpkgs, I'm generally inclined to think that this is not a widespread issue, which is also why I asked you for additional details - it's very possible we're dealing with a kernel regression of some sort and not a firmware problem if it only manifested now.

> Just expecting everybody to know about this dependency of nixos-hardware, and manually post-processing the output of update.sh does seem very brittle.

The offending change has been removed from nixos-hardware, so it's no longer an immediate issue. Other things that may be checking the linux-firmware version may still be affected though. I will not insist on the change.
