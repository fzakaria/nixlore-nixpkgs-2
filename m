From: "naveen521kk" <naveen521kk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Mon, 23 May 2022 16:25:45 +0000
Message-ID: <120479.c1134886178@nixpkgs.nixlore.dev>
In-Reply-To: <120479@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#issuecomment-1134886178
X-GitHub-Login: naveen521kk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to clear some confusion:
- https://github.com/3b1b/manim is called `manimgl` on PyPI: https://pypi.org/project/manimgl
- https://github.com/ManimCommunity/manim is called `manim` on PyPI: https://pypi.org/project/manim

The version that I think is currently present in nixpkgs is from the `manimlib` python package, which is unmaintained, see https://github.com/3b1b/manim/issues/1243 and https://docs.manim.community/en/stable/installation/versions.html.
(I inferred that from https://github.com/NixOS/nixpkgs/blob/dfd82985c273aac6eced03625f454b334daae2e8/pkgs/applications/video/manim/default.nix#L10-L13 but not sure). I think replacing that with the community version is better; a new package for `manimgl` should do for the 3b1b's version (if someone is interested in maintaining it).

On the other hand, if this package is not going to be called `manim`, I would like it to be called `manimce`, as that's how it is on [Chocolatey](https://community.chocolatey.org/packages/manimce) and other places.
