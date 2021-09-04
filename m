From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etc: Replace make-etc.sh with nix and bash
Date: Sat, 04 Sep 2021 08:50:03 +0000
Message-ID: <131102.rc702258015@nixpkgs.nixlore.dev>
In-Reply-To: <131102.rc702198042@nixpkgs.nixlore.dev>
References: <131102@nixpkgs.nixlore.dev> <131102.rc702198042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131102#discussion_r702258015
X-GitHub-Login: Mic92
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

This was fixed in https://github.com/NixOS/nixpkgs/pull/136474
