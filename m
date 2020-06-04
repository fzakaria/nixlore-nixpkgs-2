From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wait-for-it: init at unstable-2020-02-05
Date: Thu, 04 Jun 2020 19:13:29 +0000
Message-ID: <89493.c639062162@nixpkgs.nixlore.dev>
In-Reply-To: <89493@nixpkgs.nixlore.dev>
References: <89493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89493#issuecomment-639062162
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it's a very popular bash script

Not that popular according to: https://repology.org/projects/?search=wait-for-it&maintainer=&category=&inrepo=&notinrepo=&repos=&families=&repos_newest=&families_newest=

Also, what bothers me is that it seems unmaintained according to the number of open issues and PRs.

> This is especially useful when running Nix inside docker

Doesn't sound more useful for Nix vs other distros.

> The language it's written in being orthogonal. In a way, no different than python packages that we have in nix that require no compilation. Why don't we use pip or clone those as well?

Because it's a pain to handle Python deps without Nix. Consider how many things `buildPythonApplication` does for you vs what you need from `mkDerivation` - You don't need to handle:

- Dependencies.
- Wrapping executables with the proper Python environment necessary to execute Python applications.
- Using the right Python interpreter with the Right dependencies.

Dealing with Bash scripts is super easy compared to doing that for Python scripts without Nixpkgs' Python ecosystem. Note that mere Python scripts with no non-standard dependencies are sometimes rejected as well.

> On the other hand, if you still oppose - which I completely understand - I'd love some guidance and ways to contribute towards making it even more lightweight to "source" shell scripts from GitHub repos without needing files like the one I pasted above.

Definitely we are lacking such guidelines and that was the purpose of that discourse thread. I think most people consider it easy enough to `source` shell scripts for these little quirks of services startups. Personal advice: If you use this script in your services deployments, why not add it as a Git submodule to your project and track it there? If you use more of Nix vs Docker, maybe use an overlay?
