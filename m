From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.types, formats: Introduce a new `secret` type and use it for generalized secret replacements in `pkgs.formats`
Date: Thu, 30 Jun 2022 11:04:55 +0000
Message-ID: <179471.r1024654827@nixpkgs.nixlore.dev>
In-Reply-To: <179471@nixpkgs.nixlore.dev>
References: <179471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179471#pullrequestreview-1024654827
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks promising.

I suppose this is also draft because it's missing
 - [ ] tests, all of
    - `lib/tests` for the type
    - `pkgs/test` for the formats
    - `nixos/tests` for an integration test
 - [ ] documentation
     - reference documentation for each construct added
     - guide material for writing a service

If you don't mind me dumping my brain here, these are some topics that need answers in order to _validate_ the solution. Those answers need not be implementations; just outlines of designs.

 - Support secrets in the evaluator, such as with `deployment.keys` in NixOps. This currently relies on `lib.generators` to work, as `lib.generators` does not write to the store.
 - Push secrets, as opposed to pulling from files
 - Reading from commands, environment variables, systemd `LoadCredentials`
 - ramfs
 - support various sources, such as `nixos-rebuild` (secrets stored in e.g. `/root`?), `agenix`, `sops-nix`, etc - pluggable?
