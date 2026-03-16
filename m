From: "warmdarksea" <warmdarksea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] erlang: cross compile support
Date: Mon, 16 Mar 2026 18:02:25 +0000
Message-ID: <222407.c4069594760@nixpkgs.nixlore.dev>
In-Reply-To: <222407@nixpkgs.nixlore.dev>
References: <222407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222407#issuecomment-4069594760
X-GitHub-Login: warmdarksea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i tried adding a bit to this -

my approach was threading the build-platform beam packages through the top-level host-platform beamPackages by making an subattribute buildBeamPackages, which packages in the beamPackages sets can reference & references the correct erlang version package set... i don't know if this was the best approach but i eventually got akkoma (big elixir project w/ NIFs) to compile on amd64 and run on an aarch64 machine, with some concessions, like having to manually specify build/host separation in mixRelease instead of using the beamPackages.blahblah.extend function.

it's kind of ad-hoc and i don't know a lot about the beam ecosystem (or cross-compiling in general...) so it's not worth merging, but, does anyone have any input on what a better approach would be? i'm assuming we do some kind of splicing somewhere, like make-rust-platform.nix does?

my branch/changes are here: https://github.com/warmdarksea/nixpkgs/commit/392f7126bff330e994ab37421c3b43000dfd2026
