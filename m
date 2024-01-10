From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Funkwhale package and module
Date: Wed, 10 Jan 2024 20:13:17 +0000
Message-ID: <114161.c1885647801@nixpkgs.nixlore.dev>
In-Reply-To: <114161@nixpkgs.nixlore.dev>
References: <114161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114161#issuecomment-1885647801
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some updates:
- Funkwhale is hard to correctly package on NixOS. They switched to python `poetry`, which may make it easier, but I encounter an infinite recursion error with poetry2nix: https://github.com/nix-community/poetry2nix/issues/563
- [It seems like it's now possible to avoid poetry for Funkwhale on production](https://dev.funkwhale.audio/funkwhale/funkwhale/-/merge_requests/2283), but didn't try to package it this way. Any help on this is welcome!
- I'm running Funkwhale using NixOS' Postgres, Redis, nginx. But Funkwhale itself is running using `virtualisation.oci-containers` (ie. Podman/Docker) interface. [See my complete module here](https://framagit.org/ppom/nixos/-/tree/main/modules/common/funkwhale).
- I'm currently integrating Typesense in the module, [which is now supported by Funkwhale](https://dev.funkwhale.audio/funkwhale/funkwhale/-/merge_requests/2369/diffs) as of [1.4.0](https://docs.funkwhale.audio/changelog.html)
