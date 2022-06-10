From: "ScottFreeCode" <ScottFreeCode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix shell does not provide Alex, Happy to Cabal-Install
Date: Fri, 10 Jun 2022 00:30:13 +0000
Message-ID: <176887.c1151746596@nixpkgs.nixlore.dev>
In-Reply-To: <176887@nixpkgs.nixlore.dev>
References: <176887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176887#issuecomment-1151746596
X-GitHub-Login: ScottFreeCode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mmm, and based on a little experiment, `cabal v1-build` with Nix enabled in my user-level Cabal config basically seems to do the same thing that Nix's phases do, handle everything locally in `dist` with (I think) Nix-provided packages, _except_ that it is stricter about putting imported modules in the `custom-setup` `setup-depends` (I have to add `process` to `import System.Process` – good, I should figure out if I can get Nix builds to be this strict).

So using `v1-` is a much nicer workaround than my trick of calling Nix's phases.
