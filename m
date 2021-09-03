From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etc: Replace make-etc.sh with nix and bash
Date: Fri, 03 Sep 2021 23:27:46 +0000
Message-ID: <131102.rc702198042@nixpkgs.nixlore.dev>
In-Reply-To: <131102.patch.eb7120dc7996@nixpkgs.nixlore.dev>
References: <131102@nixpkgs.nixlore.dev> <131102.patch.eb7120dc7996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131102#discussion_r702198042
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
> @@ -8,21 +8,61 @@ let
> [...]
> +        fi
> +      fi
> +    }
> +
> +    mkdir -p "$out/etc"
> +    ${concatMapStringsSep "\n" (etcEntry: escapeShellArgs [
> +      "makeEtcEntry"
> +      etcEntry.source

I just came across a case where this broke something.

Imagine `source` being a path such as `./my-local-file` then this function will call `toString` on it leading to `/home/andi/somewhere/my-local-file` in the eval. This breaks setups that put version managed files into the store.

This manifests in the perl script that sets up our `/etc/` to "warn" during runtime. Example hydra job: https://hydra.nixos.org/build/151772282/nixlog/20
