From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] realmd: init
Date: Sat, 25 Nov 2023 17:38:53 +0000
Message-ID: <181145.c1826384329@nixpkgs.nixlore.dev>
In-Reply-To: <181145@nixpkgs.nixlore.dev>
References: <181145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181145#issuecomment-1826384329
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


brakenium ***@***.***> writes:

> Later I remembered I can just curl the repo's zip file. I should be able to test it out if you can
> get me an example config (assuming you're testing with AD as well)

You only need a couple lines in the config:

services.realmd.enable = true;
services.polkit.enable = true;
services.sssd.enable = true;

And then after rebuilding you can join the domain with the usual realm
commands

realm join domain.tld -U adminuser

Currently the join fails cause I need to fix the config file being
generated. Thanks for the willingness to help. I should have it fixed
soon and ready for actual testing.
