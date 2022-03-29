From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: support cross-compilation
Date: Tue, 29 Mar 2022 22:39:09 +0000
Message-ID: <148618.c1082439018@nixpkgs.nixlore.dev>
In-Reply-To: <148618@nixpkgs.nixlore.dev>
References: <148618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148618#issuecomment-1082439018
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The introspection data are required for bindings such as pygobject, gjs (at runtime) or gtk-rs (build time). In fact this is the main reason gobject-introspection was created.

Ah, okay, I see.

> The upstream pr has been lying around for two months without any progress, maybe `we could try to just do it downstream`

Do you have a link for this?  Mainly wondering: did somebody actually submit code to fix this to upstream and they're just sitting on it?  In that case, isn't that sort of one of the major use cases that `fetchpatch` is intended for?  Couldn't we point `fetchpatch` at that submitted-but-not-merged patch in the upstream code review system?

If the "upstream pr" is just a bug report and there's no implementation on the horizon, I could probably implement the "use qemu to generate the introspection data" approach.  I got pretty good at doing qemu-in-nixexprs [here](https://github.com/NixOS/nixpkgs/pull/162070#issuecomment-1055518234) and you can do some pretty slick stuff like 9pfs-mounting the host `/nix/store` (read-only) inside the guest.

The main thing I'd need is a reliable way of automatically calculating a qemu-compatible kernel derivation from a `hostPlatform`.
