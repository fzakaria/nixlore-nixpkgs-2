From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install fails if /mnt is not empty
Date: Mon, 24 Jul 2023 07:53:21 +0000
Message-ID: <244643.c1647398265@nixpkgs.nixlore.dev>
In-Reply-To: <244643@nixpkgs.nixlore.dev>
References: <244643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244643#issuecomment-1647398265
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If /mnt/mnt isn't allowed to be populated during the installation

There's actually nothing against it: the bind mount command used by the installer handles non-empty directories just fine, the only "problem" is that rmdir fails, but it's harmless.

I think the error can be ignored completely, something like `rmdir "$mountPoint" 2>/dev/null || true` should do.
