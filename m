From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add a simple builder for merging self-contained NixOS modules
Date: Thu, 11 Nov 2021 16:48:21 +0000
Message-ID: <145507.rc747660555@nixpkgs.nixlore.dev>
In-Reply-To: <145507.rc747655094@nixpkgs.nixlore.dev>
References: <145507@nixpkgs.nixlore.dev> <145507.rc747655094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145507#discussion_r747660555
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

I was more wondering why you always include the `configFile`, which looking at the pre-change snippet appears to be nullable, whereas `fileSystemsCfgFile` appears to be always used in the snippet, yet only optionally in this one (it seems like it's never null, though).

To me, the current form feels identical to just `moduleFiles = [ configFile fileSystemsCfgFile ];`
