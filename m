From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails cross-build a flake
Date: Thu, 31 Mar 2022 17:41:53 +0000
Message-ID: <166499.c1084915389@nixpkgs.nixlore.dev>
In-Reply-To: <166499@nixpkgs.nixlore.dev>
References: <166499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166499#issuecomment-1084915389
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You do mean _cross_, not _remote_ right? Otherwise I typed the following in vain:

To cross-build a configuration, you have to set the cross-build attributes, so that the _derivation_ `system` field is set to a correct value for your `--build-host`.

Inferring the cross configuration from your `--build-host` flies in the face of reproducibility, as you could accidentally cross-compile by specifying a different host. Equally, it can not even always be inferred, because some hosts can build natively for multiple `system`s.

See the `nixpkgs.*` options https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=nixpkgs+system

If you use `nixpkgs.pkgs = nixpkgs.legacyPackages.foo-linux`, which might take advantage of inter-flake eval caching at some point, you need something like https://github.com/NixOS/nixpkgs/pull/160061.
