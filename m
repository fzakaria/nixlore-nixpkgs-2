From: "holymonson" <holymonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/multiple-outputs.sh: fallback to REMOVE if out isn't in outputs
Date: Sun, 17 Jan 2021 12:11:49 +0000
Message-ID: <109599.c761802090@nixpkgs.nixlore.dev>
In-Reply-To: <109599@nixpkgs.nixlore.dev>
References: <109599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109599#issuecomment-761802090
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure what you mean by "split packages". I guess some practical examples would help.

"split packages" is a derivation contains many commands, such as those in `unixtools`.
I'm rewriting `adv_cmds` and it provides many commands including `ps`, which is required by `cmake` in bootstrap stage, so it should be better split without building other unnecessary. (That's what we are doing in _adv_cmds/boot.nix_ now.)

> I think it's been very rare in nixpkgs not to have $out. One reason is that it's where typical $PREFIX goes (many tools have some notion like that).
>
> I'm not sure about your use cases, but why REMOVE as the added fallback? Off the top of my head, I'd expect the first output to be a better choice, which could be done (I think) simply by `$outputs` instead of `REMOVE`. Or on the whole... perhaps it would be best to start by choosing some of the outputs as default and assign it to `$out`? Some hooks just need some kind of overall default output (say $PREFIX).

They're rare and mostly standalone commands without libs, so typical $PREFIX and the multiple-outputs.sh fixup are in fact meaningless in such cases. There is a trick to solve it by keeping `out` in `outputs` and `touch $out` at the end (dozens of search results in nixpkgs). I'm thinking why not getting rid of that trick since $out should not be necessary (make #16182 possible).

The REMOVE-fallback solution isn't nice I admit, so it's made drafted. I hope we could find a better way to disable all those directory mangling hooks.
