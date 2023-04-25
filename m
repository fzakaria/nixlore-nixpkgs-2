From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix cannot build aarch64-darwin Haskell binaries that don't require a nix store
Date: Tue, 25 Apr 2023 16:19:22 +0000
Message-ID: <227966.c1522074512@nixpkgs.nixlore.dev>
In-Reply-To: <227966@nixpkgs.nixlore.dev>
References: <227966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227966#issuecomment-1522074512
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your help. I'm very new to both the static binaries and macOS world though, so I have some further questions.

> If you link dynamically you end up with all the libraries from Nixpkgs, which is to be expected. Now you can use `install_name_tool`, to copy the closure of dynamic library dependencies out of the nix store and update the relevant library identification paths. Using RPATH's appropriately you can build something where the executable and the dynamic libraries are next to each other.

I'lll look more into RPATH and `install_name_tool` to try and understand how to do this.

> Option two, you pass the relevant static flags, and ensure you link everything statically. This would give you a single executable similar to linux musl static builds.

Looking up a bit on this method I found [haskell4nix's "creating statically linked binaries"](https://haskell4nix.readthedocs.io/frequently-asked-questions.html?highlight=static#creating-statically-linked-binaries) that says:

> It’s important to realize, however, that most system libraries in Nix are built as shared libraries only, i.e. there is just no static library available that Cabal could link!

I guess you somehow point to the macOS ones?

> Now, macOS (as BSDs) do not have stable sys call interfaces, and as such your "static" binary will always link dynamically to the libc on the respective system. You can simply patch up the linking to point to the system provided libc. The ones in nix would usually track the system provided close enough to just make that work.

Thanks for the clarification. I have heard "static linking doesn't work on macOS" but never gotten a good explanation of what exactly that means. I believe they were referencing what you are talking about here.

> In fact that is how I use nix as a substrate to build (mostly) statically linked macOS binaries.

Do you have any public examples of code doing this I could try building/understanding?
