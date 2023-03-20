From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitea/forgejo: create static gzip and brotli files
Date: Mon, 20 Mar 2023 09:04:19 +0000
Message-ID: <218171.rc1141807190@nixpkgs.nixlore.dev>
In-Reply-To: <218171.rc1141497213@nixpkgs.nixlore.dev>
References: <218171@nixpkgs.nixlore.dev> <218171.rc1141497213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218171#discussion_r1141807190
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/forgejo/default.nix b/pkgs/applications/version-management/forgejo/default.nix
> @@ -66,46 +70,61 @@ buildGoModule rec {
> [...]
> +    data-compressed = runCommand "data-compressed" {
> +      nativeBuildInputs = [ brotli xorg.lndir ];
> +    } ''
> +      mkdir $out
> +      lndir ${forgejo.data}/ $out/
> +
> +      # Create static gzip and brotli files
> +      find -L $out -type f -regextype posix-extended -iregex '.*\.(css|html|js|svg|ttf|txt)' | while read file; do

@Izorkin you're missing the final `';'`.
