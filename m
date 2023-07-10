From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Mon, 10 Jul 2023 15:35:28 +0000
Message-ID: <225513.c1629208781@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1629208781
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thomasjm some thoughts on usability of Julia in nixpkgs.

The standard development flow in Julia is
1a. At project creation: Create an environment with the desired set of packages using `Pk.activate(...); Pkg.add(...)`. This creates the `Project.toml` and `Manifest.toml` files specifying a set of compatible package versions.
1b. At all other uses of the project: Activate the environment using `Pkg.activate(...)`. This reads `Project.toml/Manifest.toml` files.
2. Run / develop the program.
3. (optional) When desired update the dependencies with `Pkg.update(...)`.

In its current state this PR provides a way in nix to partially implement 1a. For a smooth workflow the rest of 1a (last reported problem) and 1b should also be supported. Failing to do so, every time you use `julia.withPackages ...` you may end up with different and potentially incompatible packages voiding the main benefit of nix: reproducibility. Concretely, for 1b I'd suggest to add the possibility to create the nix environment by specifying a `Project.toml` file instead of a list of package names.
