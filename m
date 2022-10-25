From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix: NixOS `nixpkgs` registry pin as `nixos`
Date: Tue, 25 Oct 2022 21:16:25 +0000
Message-ID: <197424.rc1004972147@nixpkgs.nixlore.dev>
In-Reply-To: <197424.rc1003186991@nixpkgs.nixlore.dev>
References: <197424@nixpkgs.nixlore.dev> <197424.rc1003186991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197424#discussion_r1004972147
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -26,6 +26,7 @@
>                  system.nixos.versionSuffix =
>                    ".${final.substring 0 8 (self.lastModifiedDate or self.lastModified or "19700101")}.${self.shortRev or "dirty"}";
>                  system.nixos.revision = final.mkIf (self ? rev) self.rev;
> +                nix.registry.nixos.flake = "${self}";

I think it is a reasonable default value, but I have following issues:
1. The closure size of a NixOS raises by the size of nixpkgs, which is not always wanted.
2. Default values should not defined in flake.nix.
