From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: Introduce .inputDerivation for shell.nix build convenience
Date: Tue, 01 Sep 2020 18:34:00 +0000
Message-ID: <95536.c685057751@nixpkgs.nixlore.dev>
In-Reply-To: <95536@nixpkgs.nixlore.dev>
References: <95536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95536#issuecomment-685057751
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fzakaria Having docs for this would be awesome!

> Should `mkShell` default to building the inputDerivation?
> That would alleviate the "hidden" aspect of it.

This would be pretty inconsistent, because you'd have to decide between `nix-build shell.nix` and `nix-build shell.nix -A inputDerivation` depending on whether the expression uses `mkShell` or not.

> A really clean user experience would be to allow the following and have it return a dummy output maybe.
> 
> ```
> nix-build shell.nix
> ```

This can't work because `shell.nix` isn't any different than any other Nix file. There's nothing that could automatically transform that command to `nix-build shell.nix -A inputDerivation`, while not doing the same for every other `nix-build` command. Also note that `nix-shell` falls back to `default.nix` if it can't find a `shell.nix`.
