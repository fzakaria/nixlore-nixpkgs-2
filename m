From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: remove error for invalid node names
Date: Fri, 21 Jan 2022 13:26:42 +0000
Message-ID: <151470.c1018504182@nixpkgs.nixlore.dev>
In-Reply-To: <151470@nixpkgs.nixlore.dev>
References: <151470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151470#issuecomment-1018504182
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@elikoga 

> Is there any discussion/effort on the nixos/test-driver?

There's not like an organized team around it, but we do have a designated maintainer, @tfc and we have a number of people who care about it.

Some discussion has taken place on Matrix, but the important bits are on github.

> +1 on something like `nodes["hostname"]` I encountered some issues when having a hostname with a number at the start and automatically generated tests from https://github.com/divnix/devos

A machine in a test network could have three different names if we want, counting only the Nix side:
 - attribute name in the `nodes` attrset
 - `config.system.name` which is a NixOS concept disconnected from networking
 - `config.networking.hostname`

We'll want to have the prior two be equal and we could probably restrict them to valid python identifiers and use those to reference the machines. This leaves the actual hostname to be set to whatever one needs in the test; including any kind of weird stuff, even duplicate host names, while being distinct nodes in the script.

Having dicts like you suggest may be useful for automation, as long as they have clear names, like `nodesBySystemName` vs `nodesByHostname`.

See also https://github.com/NixOS/nixpkgs/pull/126713#discussion_r700086105
