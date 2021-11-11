From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add a simple builder for merging self-contained NixOS modules
Date: Thu, 11 Nov 2021 16:41:07 +0000
Message-ID: <145507.rc747655094@nixpkgs.nixlore.dev>
In-Reply-To: <145507.patch.c39dd3a9ae21@nixpkgs.nixlore.dev>
References: <145507@nixpkgs.nixlore.dev> <145507.patch.c39dd3a9ae21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145507#discussion_r747655094
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-zfs-image.nix b/nixos/lib/make-zfs-image.nix
> @@ -219,23 +219,12 @@ let
> [...]
> -            printf "(%s)\n" "$(cat ${fileSystemsCfgFile})";
> -            printf "(%s)\n" "$(cat ${configFile})";
> -            echo ']; }'
> -          ) > $out
> -
> -          nixpkgs-fmt $out
> -        '';
> +  mergedConfig = pkgs.mergeNixOSModules {

Unless I'm missing something, these two don't seem to be entirely identical. Shouldn't `moduleFiles` be something like `[ fileSystemsCfgFile ] ++ lib.optional (configFile != null) configFile`?
