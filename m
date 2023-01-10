From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Julia build system
Date: Tue, 10 Jan 2023 19:27:25 +0000
Message-ID: <208379.c1377743468@nixpkgs.nixlore.dev>
In-Reply-To: <208379@nixpkgs.nixlore.dev>
References: <208379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208379#issuecomment-1377743468
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've changed my mind and think it's actually challenging to solve this. Here some thoughts.

Top level dependencies are in `Project.toml`.  The full dependency graph (dependencies of dependencies) are in `Manifest.toml`.  These files are maintained by the package manager 'Pkg' not by the Julia compiler itself. The latter is "only" a consumer of those files. For 'Pkg' to work, it needs access to package registries, the General one
available at pkg.julialang.org. Generation of `Project.toml` is straightforward, generation of `Manifest.toml` is much less so.

Julia environments options in nixpkgs:

1. Single "Package Directory" (current approach)
   + Cons:
     - May get package collisions between upstream and nixpkgs provided packages.
   + Pros:
     - Simple 
     - Collisions are explicit. Can easily resolve them by dropping some nixpkgs provided packages.

2. Use _stacked_ "Package Directories"
   + Cons:
     - A package may (possibly silently) load a dependency differing (version) from what it expects. (versions are only considered by 'Pkg', not Julia itself.)
   + Pros:
     - No directory name collisions.

3. Maintain a copy of the General registry in nixpkgs and use 'Pkg' to generate 'Project.toml' and 'Manifest.toml'.
   + Cons:
     - have to regularly update it
   + Pros:
     - Can use "Project Environments" and use 'Pkg' at environment  generation.

4. Use `julia2nix` to create `Project.toml` and `Manifest.toml` on top
   of the list of packages.
   + Cons:
     - Much less user-friendly: need to generate and pass to nixpkgs 3 files instead of 1.
     - How to handle sub-sets of nixpkgs provided packages?
   + Pros:
     - No General registry in nixpkgs.
     - No collisions

5. Patch 'Pkg' and only rely on it.
   + Cons:
     - Invasive
     - Need to maintain patch
   + Pros:
     - Standard Julia development flow.

For the moment I propose to stick with version 1, the current situation.
