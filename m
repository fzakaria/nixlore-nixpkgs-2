From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Networkd containers
Date: Tue, 04 Jan 2022 20:38:02 +0000
Message-ID: <140669.c1005153033@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669#issuecomment-1005153033
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How would old things from /nix/var/nix/profiles/per-container/nixos/ and /var/lib/containers/ be migrated?

I implemented a VM test demonstrating how a migration should work: https://github.com/NixOS/nixpkgs/pull/140669/files#diff-86feebe7d88f2d7c0dd00d87e110566c6e8fcb98cefdc7a06f3478789ef55a79

* You basically rewrite the container expression (there's no way around that I'm afraid). Shouldn't be too bad though as the NixOS config inside can remain as-is in most cases, but e.g. networking, bind-mounts etc need to be adjusted.
* Containers need to be stopped
* move `/var/lib/containers/{name}` -> `/var/lib/machines/{name}`
* Apply the new NixOS config (and thus also the "new" container should be started).

The same principle applies to imperative containers.
