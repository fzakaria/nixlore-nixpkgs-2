From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module system: detect and report erroneous diamond dependency
Date: Thu, 26 Sep 2024 18:55:28 +0000
Message-ID: <215496.c2377706475@nixpkgs.nixlore.dev>
In-Reply-To: <215496@nixpkgs.nixlore.dev>
References: <215496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215496#issuecomment-2377706475
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mightyiam and I just ran into a flavor of this diamond dependency issue: our flake has 3 NixOS modules structured like this:

1. Module `Common`.
2. Module `A`, which imports `Common`
3. Module `B`, which imports `Common`

The way we have our flake structured results in `Common` being an "anonymous module with no key". We're getting errors from the nixpkgs module system complaining that `Common` is declaring options that already exist. The problem goes away if we [declare a `key` in our `Common` module](https://github.com/jfly/nixos-modules-diamond-dependency/blob/22c9cb3c66d5a102e3d617091afd901c4b2dceef/shared-module/vim-option-with-key.nix#L3).  I put together a SSCCE here: https://github.com/jfly/nixos-modules-diamond-dependency.

I am left with some questions:

- Should all "anonymous modules" explicitly declare a key?
   - If yes:
     - Is this documented anywhere?
     - Could we make this more discoverable? Perhaps by changing the nixpkgs module system to error out if a key is not specified?
   - If no: what is the right way to solve the issue described in [this sample repo](https://github.com/jfly/nixos-modules-diamond-dependency/tree/main)?
   - Or perhaps the answer is "ideally no, but it's an unsolved problem"? I think that might be what was discussed over here: https://github.com/NixOS/nixpkgs/pull/230588#discussion_r1334294197.
