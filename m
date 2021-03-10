From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.loader.grub.forcei686 fails when used in a flake
Date: Wed, 10 Mar 2021 04:53:11 +0000
Message-ID: <113581.c794877526@nixpkgs.nixlore.dev>
In-Reply-To: <113581@nixpkgs.nixlore.dev>
References: <113581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113581#issuecomment-794877526
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**flakes are not magic, they're just syntax at the edge**

This config will produce the same error without flake, if built with a nixpkgs configured for `aarch64-linux`. The error indicates that option is only valid with x86 families, and you're explicitly building that config for `aarch64-linux`: 

```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  outputs = { self, nixpkgs }: {
     nixosConfigurations = {
       # ...
       silversurfer = nixpkgs.lib.nixosSystem {
         system = "aarch64-linux";
         modules = [ ./machines/silversurfer/configuration.nix ];
       };
     };
  };
}
```
