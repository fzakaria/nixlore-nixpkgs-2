From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-with-system-extensions: WIP
Date: Thu, 02 Dec 2021 15:11:49 +0000
Message-ID: <148235.c984718160@nixpkgs.nixlore.dev>
In-Reply-To: <148235@nixpkgs.nixlore.dev>
References: <148235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148235#issuecomment-984718160
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some refs to the electron copy I would like to avoid:

<https://github.com/NixOS/nixpkgs/blob/461dd5dcaa1dc0dd10617bb8d69fbb049d801628/pkgs/applications/editors/vscode/with-system-extensions.nix#L124>

And the commented out failed attempt at using an `LD_PRELOAD` hack to trick the electron process into thinking its executable is the wrapper (so that it uses our modified `$out/lib/vscode/resources` and not the original) by changing the returned value for `/proc/self/exe` (as in `$ readlink /proc/self/exe`) :

<https://github.com/NixOS/nixpkgs/blob/461dd5dcaa1dc0dd10617bb8d69fbb049d801628/pkgs/applications/editors/vscode/with-system-extensions.nix#L132>
