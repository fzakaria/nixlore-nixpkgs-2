From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Fri, 03 Nov 2023 02:56:43 +0000
Message-ID: <225513.c1791836182@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1791836182
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all -- just wanted to collect the current status of this PR and suggest next steps.

Currently, many important Julia packages are working great, both in the terminal and graphically. We have a few feature requests and known problems outstanding:

* Be able to construct a Julia environment from a `Project.toml`/`Manifest.toml`, rather than a flat list of packages.
* Be able to supply [artifact overrides](https://pkgdocs.julialang.org/v1/artifacts/#Overriding-artifact-locations) as part of the Nix expression.
* `TempestSDR`: this package has an issue with OpenGL display on NixOS. We have a workaround earlier in this thread, but it would be good to get it working without fuss.
* CUDA: there is probably a similar issue to the OpenGL one above when it comes to leveraging hardware-specific CUDA libraries.

At this point, the way I'm feeling about it is that the PR is good and useful for many use-cases, and it would be good to merge it now.

The remaining feature requests and issues are completely valid, but solving them all here could hold up this PR for an indeterminate amount of time. Instead I'd love to tackle them all as extensions and follow-up issues. For example, the artifact overrides issue deserves a design discussion of its own. On a personal note, it would be reassuring to see that all this work isn't going to be for nothing :)

What do you all think? @GTrunSec , @NickCao , @SuperSandro2000  ?
