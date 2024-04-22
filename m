From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs podman and qemu on darwin don't play well together
Date: Mon, 22 Apr 2024 00:59:19 +0000
Message-ID: <169118.c2068303274@nixpkgs.nixlore.dev>
In-Reply-To: <169118@nixpkgs.nixlore.dev>
References: <169118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169118#issuecomment-2068303274
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Podman 5.0.0 might fix this by allowing Podman to use the builtin virtualization technology on darwin.

Apparently Podman 5.0.x requires `vfkit` to be installed in order to use the built-in hypervisor. There is no Nix package for `vfkit` and the current Nix package for Podman doesn't seem to install it.  I was able to get Nix-installed Podman to work by installing `vfkit` with (gasp) Homebrew.

I opened the following issue to report this information separately: https://github.com/NixOS/nixpkgs/issues/305868
