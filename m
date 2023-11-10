From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vcpkg: init at 2023.10.19
Date: Fri, 10 Nov 2023 23:49:55 +0000
Message-ID: <251465.c1806571205@nixpkgs.nixlore.dev>
In-Reply-To: <251465@nixpkgs.nixlore.dev>
References: <251465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251465#issuecomment-1806571205
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unless I'm mistaken, using the Nix Qt + ignoring vcpkg Qt worked correctly on my side

Then Qt don't need to be installed by vcpkg for this project when compiled in a partiacular nix environment, and the system's package manager works for its needs. Does it matter if a vcpkg package fails to install in the case a user decide to use nix's package?

> That's exactly my point, but how? What toggle do we leave to the user?

vcpkg support [overlay ports](https://learn.microsoft.com/en-us/vcpkg/concepts/overlay-ports) in `vcpkg-configuration.json`, CMake variable/environment variable `VCPKG_OVERLAY_PORTS` and vcpkg command line `--overlay-ports`. Users can simply add an overlay ports that disable Qt, and set the environment variable in the nix shell to use them. A custom registry that overrides Qt would also do the trick.

Actually, even though I wasn't able to make `gettext` and `qt` to work using vcpkg, it doesn't mean someone else won't be able to make them work and document it. We should leave that to the user. Replacing certain ports also won't help in the case users configure their default registry to point directly on vcpkg's repo like some projects do.
