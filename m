From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME renew fails if there is a local DNS server configured as the system resolver
Date: Mon, 14 Dec 2020 08:35:00 +0000
Message-ID: <106862.c744274632@nixpkgs.nixlore.dev>
In-Reply-To: <106862@nixpkgs.nixlore.dev>
References: <106862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106862#issuecomment-744274632
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is another case where our nixos-rebuild switch abstraction breaks cc @NixOS/systemd 

We really need to start taking indirect dependencies into account I think. These bugs keep popping up. As this is just another variant of https://github.com/NixOS/nixpkgs/pull/105354, https://github.com/NixOS/nixpkgs/pull/106336

We already fixed this during bootup with https://github.com/NixOS/nixpkgs/pull/99901  but `nixos-rebuild switch` doesn't take these dependencies into account at all which I consider a bug in the activation logic to be honest.


Switching to a socket-activated dns server can fix this problem. E.g. https://github.com/NixOS/nixpkgs/pull/101218 was introduced to fix the issue mentioned here. because for socket-activated units dependencies are automagic.


I would really like us to come up with a bit more generic solution
