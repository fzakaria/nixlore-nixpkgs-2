From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix cannot build aarch64-darwin Haskell binaries that don't require a nix store
Date: Tue, 25 Apr 2023 02:31:27 +0000
Message-ID: <227966.c1521073421@nixpkgs.nixlore.dev>
In-Reply-To: <227966@nixpkgs.nixlore.dev>
References: <227966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227966#issuecomment-1521073421
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you link dynamically you end up with all the libraries from Nixpkgs, which is to be expected. Now you can use `install_name_tool`, to copy the closure of dynamic library dependencies out of the nix store and update the relevant library identification paths. Using RPATH's appropriately you can build something where the executable and the dynamic libraries are next to each other.

Option two, you pass the relevant static flags, and ensure you link everything statically. This would give you a single executable similar to linux musl static builds.

Now, macOS (as BSDs) do not have stable sys call interfaces, and as such your "static" binary will always link dynamically to the libc on the respective system. You can simply patch up the linking to point to the system provided libc. The ones in nix would usually track the system provided close enough to just make that work.

In fact that is how I use nix as a substrate to build (mostly) statically linked macOS binaries.
