From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix: NixOS `nixpkgs` registry pin as `nixos`
Date: Wed, 07 Dec 2022 13:29:43 +0000
Message-ID: <197424.rc1042205503@nixpkgs.nixlore.dev>
In-Reply-To: <197424.patch.a2515f187d87@nixpkgs.nixlore.dev>
References: <197424@nixpkgs.nixlore.dev> <197424.patch.a2515f187d87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197424#discussion_r1042205503
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -26,6 +26,7 @@
>                  system.nixos.versionSuffix =
>                    ".${final.substring 0 8 (self.lastModifiedDate or self.lastModified or "19700101")}.${self.shortRev or "dirty"}";
>                  system.nixos.revision = final.mkIf (self ? rev) self.rev;
> +                nix.registry.nixos.flake = "${self}";

We're supposed to be the distro with hermeticity and no mutable global state magic. The registry can't be fixed. Do not use it.

```suggestion
```
