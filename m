From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustCrate: nondeterministic across different values of NIX_BUILD_CORES
Date: Thu, 12 Aug 2021 21:52:13 +0000
Message-ID: <130309.c897991961@nixpkgs.nixlore.dev>
In-Reply-To: <130309@nixpkgs.nixlore.dev>
References: <130309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130309#issuecomment-897991961
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since reproducible builds are desired in nixpkgs I believe that this should be changed to a fixed number. I see two main options.

- **1**: Best performance of the resulting binary, less usage of the available build resources. Note that this doesn't mean a single-threaded build as IIUC dependencies can be built in parallel. Since in my experience most of the clean build time (which Nix currently does) is building dependencies I suspect the end result isn't actually that much slower.
- **cargo default (16)**: This allows some parallelization of the building of the crate itself. 16 won't use the biggest machines but presumably we can trust upstream to pick a value that is a reasonable balance between build parallelism and resulting performance.

We could also pick our own number but that feels mostly like numberwang so I would recommend going with 1 or the upstream default.
