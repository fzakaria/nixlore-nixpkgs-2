From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] glib: add removeGIOModuleCache postIntall phase
Date: Mon, 14 Jun 2021 08:38:55 +0000
Message-ID: <126810.c860503940@nixpkgs.nixlore.dev>
In-Reply-To: <126810@nixpkgs.nixlore.dev>
References: <126810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126810#issuecomment-860503940
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, this cache does not make sense on a per-package basis, as it's meant to represent the present modules in a given environment. So when many packages are introduced these cache will no longer be valid.

I do not think this is true. The cache seems to be [per-directory and local to the scanning function](https://github.com/GNOME/glib/blob/b519cf0f3e8252790f6f54bd4e569c5b7575f72d/gio/giomodule.c#L470) so it is perfectly fine in the most common use case – scanning directories passed through the `GIO_EXTRA_MODULES` environment variable by the wrapper.

I think the issue is that the `moduleDir` should not actually be linked into the profile at all. The profile paths will not be listed in `GIO_EXTRA_MODULES` so it is pointless anyway.

In the rare case one needs to add a module (e.g. gvfs), they would add its path directly to `GIO_EXTRA_MODULES` like the [gvfs NixOS module does](https://github.com/NixOS/nixpkgs/blob/86752e44440dfcd17f53d08fc117bd96c8bac144/nixos/modules/services/desktops/gvfs.nix#L59).

In the case you want a single `buildEnv`, the builder will need to take care of running [`gio-querymodules`](https://developer.gnome.org/gio/stable/gio-querymodules.html). Just like the NixOS builder does:

https://github.com/NixOS/nixpkgs/blob/86752e44440dfcd17f53d08fc117bd96c8bac144/nixos/modules/config/system-path.nix#L165-L174

(Note that the schema compilation in there is useless these days since we are moving schemas to a different directory.)
