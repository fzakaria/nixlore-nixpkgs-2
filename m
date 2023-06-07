From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin-builder: use port 31022 by default
Date: Wed, 07 Jun 2023 11:04:41 +0000
Message-ID: <236389.rc1221394970@nixpkgs.nixlore.dev>
In-Reply-To: <236389.patch.edef4868982e@nixpkgs.nixlore.dev>
References: <236389@nixpkgs.nixlore.dev> <236389.patch.edef4868982e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236389#discussion_r1221394970
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
> @@ -67,9 +67,9 @@ in
>         '';
>      };
>      hostPort = mkOption {
> -      default = 22;
> +      default = 31022;

This will break existing installations. Can't we make it the port configurable instead? I don't think this ends up in a `system = "${...}-linux"` derivation, or at least it doesn't have to, so the cache argument doesn't apply here and we can actually do this.
