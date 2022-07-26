From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add programs.smartctl.enable option
Date: Tue, 26 Jul 2022 00:44:26 +0000
Message-ID: <182824.c1194830643@nixpkgs.nixlore.dev>
In-Reply-To: <182824@nixpkgs.nixlore.dev>
References: <182824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182824#issuecomment-1194830643
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Like having a service that gets started with a custom smartctl wrapper first in $PATH that runs sudo $real_smartctl and have the nixos module configure sudoers accordingly?

I like this approach, what about creating something like a per systemd service `secutiry.wrapper` option, just like `systemd.services.<name>.path` but with an extra step of wrapping, together with countermeasures to avoid other processes calling the wrapper directly. (This sounds more and more like a few lines in the sudoers file as I'm typing, oops)
