From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Qemu restoration
Date: Mon, 16 Aug 2021 22:19:33 +0000
Message-ID: <127933.rc689897274@nixpkgs.nixlore.dev>
In-Reply-To: <127933.rc689816033@nixpkgs.nixlore.dev>
References: <127933@nixpkgs.nixlore.dev> <127933.rc689816033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127933#discussion_r689897274
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/build-vms.nix b/nixos/lib/build-vms.nix
> @@ -4,15 +4,14 @@
>  , # Ignored
>    config ? null
>  , # Nixpkgs, for qemu, lib and more
> -  pkgs
> +  pkgs, lib

It is, because nixos-build-vms doesn't directly call `build-vms.nix`, but `lib/testing-python.nix`.
However, I missed one call in the latter, so thanks for bringing this up.
