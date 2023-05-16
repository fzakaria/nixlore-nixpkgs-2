From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: strip kernel to avoid reference cycles
Date: Tue, 16 May 2023 05:48:50 +0000
Message-ID: <228018.rc1194641285@nixpkgs.nixlore.dev>
In-Reply-To: <228018.rc1193554802@nixpkgs.nixlore.dev>
References: <228018@nixpkgs.nixlore.dev> <228018.rc1193554802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228018#discussion_r1194641285
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -119,7 +119,14 @@ rec {
> [...]
> +          # The following per-cpu defaults `target` ensure that the
> +          # image is stripped, which is now necessary in order to
> +          # avoid circular dependencies.
> +          linux-kernel = lib.optionalAttrs final.isMips {
> +            target = "vmlinux.bin";
> +          } // lib.optionalAttrs final.isPower {
> +            target = "vmlinux.strip.gz";
> +          } // (args.linux-kernel or {});

No.  Maybe they should be, but they certainly aren't.
