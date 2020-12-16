From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 5.1.0 -> 5.2.0
Date: Wed, 16 Dec 2020 02:37:37 +0000
Message-ID: <106988.c745725261@nixpkgs.nixlore.dev>
In-Reply-To: <106988@nixpkgs.nixlore.dev>
References: <106988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106988#issuecomment-745725261
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it make sense to add meson as a dep (and `--meson=meson` to configure flags)? qemu source release comes with meson 0.55.3 vendored in the tarball but it seems a little silly to let it use it...

EDIT: tried building this but it wouldn't build without a new `no-etc-install.patch` applied to `qga/meson.build`
EDIT2: after patching that out it builds but `qemu-system-x86_64: error while loading shared libraries: libpixman-1.so.0: cannot open shared object file: No such file or directory` ??? specifically building `qemu.override { gtkSupport = false; smartcardSupport = false;  hostCpuOnly = true; smbdSupport = true; }`
