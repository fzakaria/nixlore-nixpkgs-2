From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slimserver fails to communicate with Spotify on Raspberry Pi 4
Date: Thu, 14 Jan 2021 21:53:53 +0000
Message-ID: <109270.c760500227@nixpkgs.nixlore.dev>
In-Reply-To: <109270@nixpkgs.nixlore.dev>
References: <109270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109270#issuecomment-760500227
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to resolve the build problems I mentioned above: `spotty` built fine through Nix once I removed the patched version of `rust-crypto` from the project's dependencies. I pushed the nix code I have running so far to a [branch on my nixpkgs fork](https://github.com/mfrischknecht/nixpkgs/compare/slimserver-raspi...mfrischknecht:spotty?expand=1).

Now, I'm not sure how to proceed. First of all, removing the custom package generates quite a couple of changes to the project's [Cargo.lock](https://github.com/mfrischknecht/nixpkgs/blob/599552be1efbd783eed743b91fecfda159222c48/pkgs/tools/audio/spotty/use-cargo-rust-crypto.patch) file. Also, since the original discussion on the custom `rust-crypto` branch used revolved around [issues on Intel Westmere CPUs](https://github.com/plietar/librespot/issues/155), the resulting binary will most likely not work properly on those. At the same time, since `spotty` uses a customized fork of `librespot`, simply updating that dependency also isn't enough to avoid the `rust-crypto` fork, although the mainline library seemingly [has moved on to another crypto library in 2018](https://github.com/librespot-org/librespot/pull/239).

On my branch, I just added it as another entry under `pkgs/tools/audio`, but given the above, that might not be the best idea. Would it be a better option to add it as a separate nix file to `pkgs/servers/slimserver` and just importing and adding it to `wrapProgram` using `optional`?

...or should I better just maintain this in a separate repository and pull it in via `pkgs.slimserver.overrideAttrs` and `services.slimserver.package`? If so, can you give me a hint on how I could influence the `wrapProgram` call via `overrideAttrs` (I've never done that so far)?
