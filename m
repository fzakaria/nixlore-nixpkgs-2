From: "szhorvat" <szhorvat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] igraph: 0.8.5 -> 0.9.1
Date: Thu, 25 Mar 2021 12:33:37 +0000
Message-ID: <117512.c806656395@nixpkgs.nixlore.dev>
In-Reply-To: <117512@nixpkgs.nixlore.dev>
References: <117512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117512#issuecomment-806656395
X-GitHub-Login: szhorvat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some comments on this from an igraph developer:

 - `bison` and `flex` are not needed to build from the release tarball. They are only needed to build from the git repo directly.
 - By default, igraph detects dependencies: it uses external versions when it finds them and uses bundled ("vendored") versions when it does not. Depending on how NixOS works, you may want to not rely on auto-detection and instead explicitly set it to use vendored/external to make the build process fully deterministic. See here: https://igraph.org/c/doc/igraph-Installation.html#igraph-Installation-notes-for-package-maintainers  The same goes for which BLAS/LAPACK implementations to use. If there are multiple on a system, it will pick up an arbitrary one, but you can choose a specific one.
 - You are currently building a static library. Is this what you want? I would have assumed most Linux distros want the shared one.
 - Link-time optimization provides real benefits, and no significant drawbacks in terms of build time, assuming that you build a shared library (building tests will be super slow if you're building the static one). This can also be set to `AUTO` in which case it'll use it only if it actually works.
 - python-igraph 0.9.1 should come out very soon now, and I would recommend waiting for it. In 0.9.1 one can control much better how the C core is built/used (e.g. if you want to use external dependencies or not). If you don't wait, I recommend upgrading to 0.9.1 as soon as it comes out.
