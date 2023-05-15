From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems: strip kernel to avoid reference cycles
Date: Mon, 15 May 2023 09:09:51 +0000
Message-ID: <228018.rc1193554802@nixpkgs.nixlore.dev>
In-Reply-To: <228018@nixpkgs.nixlore.dev>
References: <228018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228018#discussion_r1193554802
X-GitHub-Login: alyssais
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

Can you explain why this change is necessary? Doesn't platforms.nix already take care of it?  (Although I realise we're missing a big-endian POWER definition in platforms.nix.)
