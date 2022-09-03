From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support multiple Mesa versions?
Date: Sat, 03 Sep 2022 11:32:45 +0000
Message-ID: <189340.c1236101216@nixpkgs.nixlore.dev>
In-Reply-To: <189340@nixpkgs.nixlore.dev>
References: <189340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189340#issuecomment-1236101216
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu I'm not really sure how your approach would look like (i.e., how exactly would you propose implementing this?) but here are some notes from me:
- This would definitely require additional Mesa maintainers that commit to it (I'm already getting too slow so Mesa needs help as is). This is IMO the most important point to figure out. Someone needs to implement and maintain it.
- I'm not really that convinced that we would gain much. We could add a mesa-amber package for older hardware (e.g., Arch has one: https://archlinux.org/packages/extra/x86_64/mesa-amber/), Mesa should be quite backwards compatible, on nixpkgs-unstable we're already using the most recent Mesa version (apart from RCs and .0 development releases) so we'd basically have to switch to the `main` branch which is always undesirable for Nixpkgs IMO because how to decided how often to update and to which revisions? IMO an overlay would be much better for this purpose (i.e., no Nixpkgs changes should be required).
- It'd be mainly useful for nixos-stable (I guess someone could maintain something like a `mesa-rolling` package on the current stable release).
- Exchanging Mesa versions is currently unelegant (https://nixos.wiki/wiki/OpenGL#Testing_Mesa_updates) so this should ideally be improved first.
