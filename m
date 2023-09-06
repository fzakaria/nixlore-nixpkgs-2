From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Wed, 06 Sep 2023 02:22:12 +0000
Message-ID: <225513.c1707552476@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1707552476
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the `julia.withPackages ["TempestSDR"]` failure is because one of its dependencies, `GLMakie`, fails to fetch Nix hashes upstream in https://github.com/codedownio/General. This appears to be because one of the revisions in its `Versions.toml` does not exist in its git repo.

I'll need to make the `registry2nix` tool fail in a more fine-grained way, so that one version can fail while the others still succeed. That way we'll hopefully get a working version of `GLMakie`.

> Separately, do you think there is a path to incorporating [artifact overrides](https://pkgdocs.julialang.org/v1/artifacts/#Overriding-artifact-locations) into this work?

Sure, that should be straightforward. I suppose the best way might be to allow passing in a string with actual `Overrides.toml` file contents. It would be easy to stick these into the depot during the build process.

Alternatively, we could come up with our own API that allows you to pass a map of artifact hash to Nix path, or something. That would have more structure, but it would be more difficult to match the full functionality of an `Overrides.toml` file, which can use artifact hash, or package UUID + artifact name, etc.
