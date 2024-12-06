From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nscd/nscnd socket access errors
Date: Fri, 06 Dec 2024 22:31:19 +0000
Message-ID: <259352.c2524320488@nixpkgs.nixlore.dev>
In-Reply-To: <259352@nixpkgs.nixlore.dev>
References: <259352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259352#issuecomment-2524320488
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what normally creates the `/var/run` symlink but we should just add a `tmpfiles.d` rule so that it's always created. We should not depend on long lived filesystem state e.g the rootfs could be tmpfs.
