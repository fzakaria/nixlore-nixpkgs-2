From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Submodules need a default value
Date: Fri, 25 Feb 2022 18:44:36 +0000
Message-ID: <161566.c1051103735@nixpkgs.nixlore.dev>
In-Reply-To: <161566@nixpkgs.nixlore.dev>
References: <161566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161566#issuecomment-1051103735
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also originally did this in https://github.com/NixOS/nixpkgs/pull/132448, but then [decided against that](https://github.com/NixOS/nixpkgs/pull/132448#issuecomment-1043202608), because it could break things that rely on submodule values not being defined. I'm thinking of use cases where the "option is not defined" error tells the user that they need to define it.

But I thought about it again, and I now think that options being allowed to not have a value defined is almost certainly an anti-pattern, it feels like one of the few thorns sticking out of the module system. You can always make it have a default value (e.g. null) and then handle the logic for such a value at the call site. While it's possible to handle this similarly with `options.*.isDefined`, once an option is defined you can't undefine it.
- Though for values nested within an option, I think we still want a way to unset it, see e.g. https://github.com/NixOS/nixpkgs/pull/63553. The main difference between options being unset and values within them is that the attributes of options can't disappear (you can always rely on `options.environment.systemPackages` existing), while the same doesn't hold for values within an option (e.g. `hardware.bluetooth.settings.General.ControllerMode` could be not defined). While I think it's a bad idea for programs to depend on options being defined or not, we need something like `mkUnset` for the few that do.

So this means that I feel like it might be a good idea to introduce default values for not just submodules, but also other types where it makes sense (maybe by reusing `emptyValue`)
