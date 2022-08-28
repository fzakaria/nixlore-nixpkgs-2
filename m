From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pyjson5: remove duplicate package, python310Packages.json5: 0.9.6 -> 0.9.9
Date: Sun, 28 Aug 2022 10:26:43 +0000
Message-ID: <188601.c1229427312@nixpkgs.nixlore.dev>
In-Reply-To: <188601@nixpkgs.nixlore.dev>
References: <188601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188601#issuecomment-1229427312
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- python39Packages.jupyterlab
- python39Packages.jupyterlab-git
- python39Packages.jupyterlab-lsp
- python39Packages.jupyterlab_server
- python39Packages.jupytext

  14 packages built:

- manim
- python310Packages.graphtage
- python310Packages.json5
- python310Packages.jupyterlab
- python310Packages.jupyterlab-git
- python310Packages.jupyterlab-lsp
- python310Packages.jupyterlab_server
- python310Packages.jupytext
- python310Packages.webdav4
- python310Packages.wsgidav
- python39Packages.graphtage
- python39Packages.json5
- python39Packages.webdav4
- python39Packages.wsgidav

Looks like python39Packages.jupyterlab_server for Python 3.9 is broken.
```console
> ERROR: Could not find a version that satisfies the requirement importlib-metadata>=3.6; python_version < "3.10" (from jupyterlab-server) (from versions: none)
> ERROR: No matching distribution found for importlib-metadata>=3.6; python_version < "3.10"
> 
```
The error is unrelated to the pyjson5/json5 changes.

See https://hydra.nixos.org/build/188396076#tabs-summary

EDIT: Fixed with https://github.com/NixOS/nixpkgs/pull/188608
