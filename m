From: "fungalcofe" <fungalcofe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make epmd optionnal with Pleroma service
Date: Fri, 03 Sep 2021 11:49:46 +0000
Message-ID: <136405.c912478179@nixpkgs.nixlore.dev>
In-Reply-To: <136405@nixpkgs.nixlore.dev>
References: <136405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136405#issuecomment-912478179
X-GitHub-Login: fungalcofe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I simply tested with `systemctl status epmd.service` and `ss -lptn | grep epmd`.

It took me times but I bootstrapped a nix configuration to have a working Pleroma VM (btw `pleromaStartPre` fails because DB migration takes too much time).
With `services.pleroma.epmd = false;` `epmd.service` does not exist but Pleroma indeed starts an ad-hoc `epmd`.

Since it's a BEAM argument, I don't think `epmd` can be switched off from the service, package should be edited.
I don't know if I should edit the package too.
