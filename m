From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grub menu not readable / old configuration always chosen
Date: Sun, 07 May 2023 04:28:27 +0000
Message-ID: <227742.c1537286237@nixpkgs.nixlore.dev>
In-Reply-To: <227742@nixpkgs.nixlore.dev>
References: <227742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227742#issuecomment-1537286237
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found this [systemd issues](https://github.com/systemd/systemd/issues/15068) that describes precisely the situation. The [proposed solution ](https://github.com/systemd/systemd/issues/15068#issuecomment-1012192112) ("run `bootctl set-default ""` to delete the default EFI var ") worked: I was able to delete the config generation 32 and now upon `nixos-rebuild switch`, any new config gets chosen per default as expected.
