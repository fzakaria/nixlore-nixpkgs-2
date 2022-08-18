From: "tars0x9752" <tars0x9752@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blesh: unstable-2022-07-24 -> unstable-2022-07-29, refactor
Date: Thu, 18 Aug 2022 03:28:41 +0000
Message-ID: <185866.c1219003034@nixpkgs.nixlore.dev>
In-Reply-To: <185866@nixpkgs.nixlore.dev>
References: <185866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185866#issuecomment-1219003034
X-GitHub-Login: tars0x9752
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I was just about to ask you as well and I didn't expect a reply from you. Thanks for the reply!

I basically have the same opinion as you do.  Assigning the value to `EPOCHREALTIME` makes no sense and I guess quite a few people (or maybe zero people) unset `EPOCHREALTIME`. 

However, I think `nix develop` command's behavior should be discussed at NixOS/Nix repostiory and what we should talk about is how to deal with it (or do nothing) as a package of the Nix/nixpkgs ecosystem. 

The problem is that regardless of whether the behavior of the `nix develop` command is changed or not, the current `nix develop` command gives a warning when it's used with `ble.sh`. And the users can be confused as to why the warning is given in the first place and it could make users to spend all day debugging. (as I did.)

My idea is that it would be more user-friendly to just silence the warning by patching and remove the readonly. Because I assume it's highly uncommon to unset `EPOCHREALTIME` in the first place, as you say. So almost no one gonna unset `EPOCHREALTIME` I guess. And adding a notice like `do not unset EPOCHREALTIME. it will break ble.sh` in README or somewhere else for Nix users would be a compromise for the readonly role. (NOTE: I'm only talking about the nixpkgs's `ble.sh` here, the original `ble.sh` itself should keep the readonly flag.) 

These are my thoughts. Cheers!

---

(A little side-note: Since Bash does not have readonly on it by default, it's possible to unset it in plain Bash even if it's not a good idea. So actually we really need to think carefully about what `nix develop` should behave since `nix develop` is not a opinionated command I think.)
