From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeBinaryWrapper: Variable expansion at runtime
Date: Wed, 11 May 2022 21:41:00 +0000
Message-ID: <172583.c1124320131@nixpkgs.nixlore.dev>
In-Reply-To: <172583@nixpkgs.nixlore.dev>
References: <172583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172583#issuecomment-1124320131
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It does, see the man page. Probably just calls `system(3)` under the hood. Having to choose between that and build-time error detection is a tough call.

Oh. This is really unexpected.

       The expansion done consists of the following stages: tilde
       expansion (replacing ~user by user's home directory), variable
       substitution (replacing $FOO by the value of the environment
       variable FOO), command substitution (replacing $(command) or
       `command` by the output of command), arithmetic expansion, field
       splitting, wildcard expansion, quote removal.

> Found a derivation using this:
> 
> https://github.com/NixOS/nixpkgs/blob/cdb8f017e7e4ca155646b87bd56dc5a57dec0fd4/pkgs/applications/virtualization/docker-slim/default.nix#L35

This looks like it could easily be changed to use `$PWD` though. We actually probably should do this anyway because spawning a shell just to get current directory seems unecessary.

But yeah, I understand that other usages may be more legitimate. So for now I am pending more for not having any checks, at all. We can think about how to do a proper checking later on.
