From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP]: initrd: Use systemd
Date: Tue, 24 Aug 2021 09:06:05 +0000
Message-ID: <120015.rc694663498@nixpkgs.nixlore.dev>
In-Reply-To: <120015.patch.7fd29f666f7c@nixpkgs.nixlore.dev>
References: <120015@nixpkgs.nixlore.dev> <120015.patch.7fd29f666f7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120015#discussion_r694663498
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/make-initrd-ng-tool.nix b/pkgs/build-support/kernel/make-initrd-ng-tool.nix
> @@ -0,0 +1,10 @@
> +{ rustPlatform }:

You can drop the `cargoSha256` and use the `cargoLock` attribute instead:

```nix
buildRustPackage {
# ...
   cargoLock = {
     lockFile = ./Cargo.lock;
   };
# ...
}

```

This will also allow pulling in dependencies and updating them without having to care about the vendored package hashsum
