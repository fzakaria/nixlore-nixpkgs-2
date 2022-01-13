From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ddclient: make nsupdate protocol usuable
Date: Thu, 13 Jan 2022 19:54:41 +0000
Message-ID: <154124.c1012459139@nixpkgs.nixlore.dev>
In-Reply-To: <154124@nixpkgs.nixlore.dev>
References: <154124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154124#issuecomment-1012459139
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is not true. If it cannot find the user than something is wrong with your nss setup.

Thanks for the hint, I'll look into that. I'd been trying to look for documentation on how `DynamicUser` interacts with exec/etc for ages now .-.

> Systemd creates this user before starting PreStart. Was nscd by chance restarted in the middle?

Possibly! It certainly broke a switch :(

> What is the full restart log, when you run an upgrade?

I can try to look into it in a bit but if it indeed is related to nscd updating at the same time, I've already performed the update by now ><

EDIT: does that mean units using dynamicuser need an `After = nscd` or something then..?
