From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd v249
Date: Thu, 19 Aug 2021 23:25:04 +0000
Message-ID: <131618.rc692554726@nixpkgs.nixlore.dev>
In-Reply-To: <131618.patch.64556974b667@nixpkgs.nixlore.dev>
References: <131618@nixpkgs.nixlore.dev> <131618.patch.64556974b667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131618#discussion_r692554726
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tpm2-tss/default.nix b/pkgs/development/libraries/tpm2-tss/default.nix
> @@ -3,6 +3,14 @@
> [...]
>  }:
> +let
> +  # Since tpm2-tss is a build input to our (full) systemd build
> +  # we can't have packages the closure of tpm2-tss that depend on systemd itself.
> +  # Since procps is only used during tests (which are executed within the Nix sandbox)
> +  # we can safely pass a version that doesn't support systemd specific information.
> +  procpsWithoutSystemd = procps.override { withSystemd = false; };
> +  procps_pkg = if stdenv.isLinux then procpsWithoutSystemd else procps;

I don't think it would hurt to use the withSystemd = false; version everywhere, since that flag is probably only relevant on linux anyway. Let's simplify this?
