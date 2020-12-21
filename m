From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pop-os-shell: init at 1.1.0
Date: Mon, 21 Dec 2020 14:42:48 +0000
Message-ID: <104160.c749008197@nixpkgs.nixlore.dev>
In-Reply-To: <104160@nixpkgs.nixlore.dev>
References: <104160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104160#issuecomment-749008197
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrapper likely will not work since extensions are usually scripts that will be loaded, not executed as programs, so there is nothing to wrap. And propagation only ensures that packages depending on package that propagates something have the propagated dependencies as if in `buildInputs` (or in case of Python before https://github.com/NixOS/nixpkgs/pull/102613, they will be propagated to wrapper) so that will not help either.

We need to patch those files with `gjs` paths, see https://github.com/NixOS/nixpkgs/blob/2a058487cb7a50e7650f1657ee0151a19c59ec3b/pkgs/desktops/gnome-3/extensions/drop-down-terminal/default.nix#L16-L21 for an example.
