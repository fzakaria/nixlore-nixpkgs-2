From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `config`-driven submodules?
Date: Tue, 01 Mar 2022 00:39:30 +0000
Message-ID: <158598.c1054854982@nixpkgs.nixlore.dev>
In-Reply-To: <158598@nixpkgs.nixlore.dev>
References: <158598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158598#issuecomment-1054854982
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had this recent insight which plays into this: The main difference between options and types is mainly just that options can have documentation and defaults. If we could unify options and types many nice things might become possible:
- Freeform modules are currently rather hackily implemented since it mixes the concepts of options and types
- Option sets would be implemented as just submodules, also mentioned in https://github.com/NixOS/nixpkgs/pull/156533#issuecomment-1054527558
- You could add documentation to the `types.str` in `types.attrsOf types.str`
- The `mkIf`, which can currently only prevent attribute names or list elements of _types_ to be elided, could become applicable to options themselves. Similarly for a potential [mkUnset](https://github.com/NixOS/nixpkgs/pull/63553). This ties into this issue here
