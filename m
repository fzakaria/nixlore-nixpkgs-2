From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: simplify building nix store image
Date: Sat, 08 Jul 2023 23:59:55 +0000
Message-ID: <241373.r1520825752@nixpkgs.nixlore.dev>
In-Reply-To: <241373@nixpkgs.nixlore.dev>
References: <241373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241373#pullrequestreview-1520825752
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Good news: `darwin.builder` seems to work perfectly on `x86_64-darwin` with these change (modulo patching `e2fsprogs` to work around a bug fixed by the upcoming Darwin stdenv rework).

Less good news: Previously it instantly started the VM boot and went right into systemd; now there's ~20-25 additional seconds of building the Nix store image on every run. Presumably some regression here is unavoidable, but it's a little unfortunate. Not sure if making the `mkfs.erofs` change being discussed here would make a significant difference to that. It would be really nice if we could use overlay stores or something here to avoid building the image entirely, but I don't know if that's viable.

Wouldn't want to block this PR on that account as it seems like a good change in general, but the slowdown from not having a cached store is a little unfortunate and hopefully we can do something in the future to address that.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
