From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_kakounePlugins:_use_vim=E2=80=99s_update.py_scr?= =?utf-8?q?ipt_to_generate_plugins?=
Date: Mon, 04 Jan 2021 15:42:59 +0000
Message-ID: <108363.c754049470@nixpkgs.nixlore.dev>
In-Reply-To: <108363@nixpkgs.nixlore.dev>
References: <108363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108363#issuecomment-754049470
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the feedback @eraserhd!

> Moving shared functionality into something intended to be a library, if there is one for python routines, would be a non-fragile way of deduplicating the functionality.

Good idea, I’ll try to move the common parts into `maintainers/scripts/`.

The default `installPhase` copies the whole repository into the autoload directory (which is `rtpPath` in `build-kakoune-plugin.nix`). Most of the new plugins I added are not present in `overrides.nix`. The plugins in `overrides.nix` either have custom build or install steps or are not hosted in a GitHub repository.

> …at least for the license and probably for more meta.

Right, if a plugin is not added to `overrides.nix`, most metadata is missing (the script only sets `meta.homepage`). I hoped this would be fine as it is the same behaviour as for vim plugins.
