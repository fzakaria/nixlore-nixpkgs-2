From: "mainrs" <mainrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Fri, 07 Jan 2022 11:27:00 +0000
Message-ID: <120479.c1007335403@nixpkgs.nixlore.dev>
In-Reply-To: <120479@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#issuecomment-1007335403
X-GitHub-Login: mainrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi there!
> 
> I only recently (on christmas ;) continued working on this, trying to provide the most recent version of manim-community... @collares is completely right. I have a local branch for v0.10.0 which at least is building on my system. I will push that later after some cleanup. But the problem with any release > 0.10.0 is the `skia-pathops` library dependency, which doubles the packaging effort for manim. Packaging `skia-pathops` would involve bazel-build-system which is completely new to me and from what I can see in existing packages in nixpkgs, it looks quite complicated.

I've tried to go an easier route and use `pkgs.poetry2nix.mkPoetryApplication` with overrides to the dependencies that need native stuff. The problem that made it not work for me was that the build somehow didn't find files that were present inside `skia-pathops`. It tried to look for the `pyproject.toml` file but couldn't open it. Checking out the same commit used revealed that the file was actually there.
