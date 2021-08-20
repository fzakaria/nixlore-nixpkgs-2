From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd v249
Date: Fri, 20 Aug 2021 00:07:29 +0000
Message-ID: <131618.rc692568965@nixpkgs.nixlore.dev>
In-Reply-To: <131618.rc692554726@nixpkgs.nixlore.dev>
References: <131618@nixpkgs.nixlore.dev> <131618.rc692554726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131618#discussion_r692568965
X-GitHub-Login: andir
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

That wouldn't work was it is a different package on not-linux and thus we can't disable it in that case. I shouldn't have removed the comment that I had here before :)
