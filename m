From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgweather: enable introspection on cross builds
Date: Mon, 12 Aug 2024 20:48:13 +0000
Message-ID: <251956.c2284880162@nixpkgs.nixlore.dev>
In-Reply-To: <251956@nixpkgs.nixlore.dev>
References: <251956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251956#issuecomment-2284880162
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i think the problem, is that qemu is dynamic, so the host qemu (x86 LE) is trying to load a `$LD_PRELOAD` for the guest (ppc64 BE)

i see. i'm not using `mesonEmulatorHook`, nor `stdenv.hostPlatform.emulatorFor ...`. is there a setup hook that uses qemu, which i should be concerned about (maybe `gobject-introspection` does that?), or are you worried for `binfmt` users?
