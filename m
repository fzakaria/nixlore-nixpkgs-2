From: "maxhille" <maxhille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aether: init at 2.0.0-dev.15
Date: Tue, 20 Jul 2021 14:24:47 +0000
Message-ID: <130105.c883436876@nixpkgs.nixlore.dev>
In-Reply-To: <130105@nixpkgs.nixlore.dev>
References: <130105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130105#issuecomment-883436876
X-GitHub-Login: maxhille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The build did fail to fetch the archive though. That's hard to test locally because fixed-output derivation outputs are always cached. You can delete the cached paths from your store using

Turns out that missing dot was my fault somehow. Fixed now

> ```
> nix-store --delete $(nix-store -q --outputs $(nix-instantiate -A aether.srcs))
> ```
>
> If deletion fails, you may have to remove gc roots:
>
> ```
> nix-store -q --roots $(nix-instantiate -A aether.srcs)
> ```
Thanks for the pointer.

FYI I had to do `nix-store -q --roots $(nix-instantiate -E 'with import <nixpkgs> {}; callPackage ./default.nix {}' -A srcs)` otherwise `nix-instantiate` would fail with `error: cannot auto-call a function that has an argument without a default value ('autoPatchelfHook')`.
