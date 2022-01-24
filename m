From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib and pkgs.lib loose sync when trying to overlay lib
Date: Mon, 24 Jan 2022 13:52:35 +0000
Message-ID: <156312.c1020123129@nixpkgs.nixlore.dev>
In-Reply-To: <156312@nixpkgs.nixlore.dev>
References: <156312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156312#issuecomment-1020123129
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not possible to override `lib` from within a module, as this would create an infinite recursion:

To evaluate `config.system.build.toplevel` (ie the "whole" config), we must evaluate all module `config`s, many of which are defined through `lib.mkIf` and therefore `lib`, which would have to come from, again, the `config`s.

To override the `lib` module argument, you'll have to pass the modified `lib` to the `nixosSystem` function.

cc @ncfavier If we do make `nixosSystem` use the final lib, we can recommend `let lib = nixpkgs.lib.extend foo; in lib.nixosSystem`. Working with only one `lib` like that is perhaps easier.
