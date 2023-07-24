From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/run/wrappers` not mounted when `boot.initrd.systemd.enable = true`
Date: Mon, 24 Jul 2023 06:36:07 +0000
Message-ID: <244737.c1647299898@nixpkgs.nixlore.dev>
In-Reply-To: <244737@nixpkgs.nixlore.dev>
References: <244737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244737#issuecomment-1647299898
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, the same issue with `/sysroot/run/wrappers` exists with `/sysroot/nix/store`.

So now I have a system that has booted with systemd in initrd but `/nix/store` has not been properly bind mounted in read-only mode.

Are you able to run `touch /nix/store/test` as root without any errors, or does it fail with a `Read-only file system` error?

That command should fail with a read-only FS error (when ran as root)... it should not succeed.
