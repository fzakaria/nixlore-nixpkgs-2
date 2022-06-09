From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: add kexec-tarball
Date: Thu, 09 Jun 2022 20:35:31 +0000
Message-ID: <176004.c1151594388@nixpkgs.nixlore.dev>
In-Reply-To: <176004@nixpkgs.nixlore.dev>
References: <176004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176004#issuecomment-1151594388
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not seen any incompatibilities issues with delivering an own `kexec` in various Linux distributions I tested this kexec tarball before. Can you elaborate on that? Afaik it's a kernel api that should be the same everywhere. kexec tools might be not as clean as doing `systemctl kexec`, but if one does not care about the previous system than the old state does not really matter.

> The kexec-tarball introduced here brings the kexec binary and all of its transitive dependencies in nix/store inside the tarball, which needs to be extracted to /. This assumes that location is something the user is able to write to.

You need root permission to do kexec anyway, so writing permissions can be expected. The transitive dependencies is actually whole point of this tarball. Extracting to `/` is fine if you don't intend to keep the original OS, which is the main use case for kexec-based installers as far as I cann see..
