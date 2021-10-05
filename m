From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS's systemd abstraction doesn't work with systemd template units
Date: Tue, 05 Oct 2021 16:29:19 +0000
Message-ID: <135557.c934568003@nixpkgs.nixlore.dev>
In-Reply-To: <135557@nixpkgs.nixlore.dev>
References: <135557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135557#issuecomment-934568003
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using instances of systemd services create by the module system in `OnFailure=` clauses *does* work on recent nixos-unstable (c21ba4f7bb4a3d621eb1d187e6b5e816bb85380c), as does the snippet from https://github.com/NixOS/nixpkgs/issues/135557#issuecomment-904680065 after suffixing `.service` to each required unit.

this does feel like it's behaving correctly: referencing templated units with parameters elsewhere invokes them as expected, and defining them through the module system defines them as though they hadn't existed before. maybe we should have a `systemd.dropIn.<name>` to explicitly configure overrides?
