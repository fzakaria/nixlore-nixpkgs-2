From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUDA-Team: migrate to `autoAddDriverRunpath`
Date: Mon, 05 Oct 2026 13:53:54 +0000
Message-ID: <232420.c5995893936@nixpkgs.nixlore.dev>
In-Reply-To: <232420@nixpkgs.nixlore.dev>
References: <232420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232420#issuecomment-5995893936
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is pretty much done? I'll close in a week if no one has any objections.

```
$ rg addOpenGLRunpath
nixos/doc/manual/release-notes/rl-2405.section.md
637:- `addDriverRunpath` has been added to facilitate the deprecation of the old `addOpenGLRunpath` setuphook. This change is motivated by the evolution of the setuphook to include all hardware acceleration.

pkgs/development/cuda-modules/README.md
90:`addOpenGLRunpathHook` prepends the `/run/opengl-driver` path, so that would
93:The current solution is to do something similar to `addOpenGLRunpathHook`: the
98:`addOpenGLRunpathHook`, so that it appears _before_ in the `DT_RUNPATH` and
$ rg autoAddOpenGLRunpathHook
nixos/doc/manual/release-notes/rl-2405.section.md
278:- `cudaPackages.autoAddOpenGLRunpathHook` and `cudaPackages.autoAddDriverRunpath` have been deprecated for `pkgs.autoAddDriverRunpath`. Functionality has not changed, but the setuphook has been renamed and moved to the top-level package scope.
```
