From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Julia build system
Date: Thu, 12 Jan 2023 18:54:24 +0000
Message-ID: <208379.c1380866898@nixpkgs.nixlore.dev>
In-Reply-To: <208379@nixpkgs.nixlore.dev>
References: <208379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208379#issuecomment-1380866898
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@benneti I believe I've found a solution to name clashes using approach 2. (stacked package directories). The package collection in nixpkgs and the upstream one now live in different directories. This way we don't get name collisions between the two. Name clashes in each of the two collections can be avoided by using `julia2nix`.

Now, if you just import a package directly (as previously suggested), Julia will pick the first one found. If both collections have a version of it, the upstream one will be used (without version checks). The trick to pick the right version is to use `Pkg` and create (or activate) an environment for the local project and add the packages in it. This way `Pkg` does check the version and will instruct Julia to load the appropriate one. I've instructed `Pkg` to
work "offline" so as to prefer local packages. If necessary, it will still download the General registry. If you already have a copy of the registry, and you get an error about a missing package version, you may have to update the registry manually (registry update). (One can still disable the offline mode with `import Pkg; Pkg.offline(false)`, but you may get non-working packages directly from pkg.julialang.org).

It would be helpful if you could try if it solves your problem. Note that I had to update the nixpkgs collection, and you'll have to do the same for the upstream ones because I had to add an extra piece of information to the definitions. To get an old version with `julia2nix` you can use the `Pkg` syntax, e.g., `julia2nix package@1.4`.
