From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overridding arguments to cudnn is difficult
Date: Fri, 15 Mar 2024 16:02:17 +0000
Message-ID: <116691.c1999974135@nixpkgs.nixlore.dev>
In-Reply-To: <116691@nixpkgs.nixlore.dev>
References: <116691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116691#issuecomment-1999974135
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/cuda-maintainers note that the situation got even more complicated now that `manifest.nix` and `multiplex.nix` have been introduced: our `.override` isn't really public anymore, only `overrideAttrs` and` overrideScope` are. Note also that the original point about wrapping multiple layers of `callPackage` still stands e.g. for `cudaPackages.backendStdenv`.


Another instance where the issue with `.override`s shows is `pyproject.nix`: it produces values that can be rendered into a `buildPythonPackage (...)` value, but not into a `callPackage`-able values ("recipes", cf. https://fosdem.org/2024/schedule/event/fosdem-2024-3107-units-of-composition-recipes-overlays-and-packages/)
