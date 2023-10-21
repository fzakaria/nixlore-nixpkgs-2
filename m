From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python-matter-server` missing runtime dependencies in nixpkgs-unstable.
Date: Sat, 21 Oct 2023 11:44:57 +0000
Message-ID: <255774.c1773766342@nixpkgs.nixlore.dev>
In-Reply-To: <255774@nixpkgs.nixlore.dev>
References: <255774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255774#issuecomment-1773766342
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (Note that home-assistant-chip-core depends on openssl_1_1, which is end-of-life, and is another sign this may not be the right dependency for matter's matter integration)

It is the correct dependency, we're just talking about a shitty vendor consortium, where nobody cares about that kind of thing.

https://github.com/project-chip/connectedhomeip/issues/25688

> The package at issue appears to be [home-assistant-chip-core](https://github.com/NixOS/nixpkgs/blob/fdebb755af09943202242371f0e5a79b6c7332c5/pkgs/development/python-modules/home-assistant-chip-core/default.nix#L4), which indicates its homepage is [home-assistant-libs/chip-wheels](https://github.com/home-assistant-libs/chip-wheels), which is just a collection of patches for [project-chip/connectedhomeip](https://github.com/project-chip/connectedhomeip). I tried applying these patches to a clean checkout of connectedhomeip, but it appears like all of them are included upstream as of the latest master

We use the home assistant built wheels, because interacting with the upstream connectedhomeip repository was painful to me. 

> home-assistant-chip-core is simply fetched from PyPI, and the upstream package is lacking the same files.

It is in fact in there.

```
lib/python3.10/site-packages/chip/exceptions/__init__.py
```

> I also do not know what commit of connectedhomeip would be the right commit to build from.

The same version as home assistant requires, if you want to use it with home assistant.

---

Please check https://github.com/NixOS/nixpkgs/pull/262521, where I included some fixes. It is not quite there yet, and I don't currently understand the problem, so some fresh eyes are welcome to take a look.
