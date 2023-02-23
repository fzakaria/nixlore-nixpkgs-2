From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mako: add jq and systemd to PATH of makoctl
Date: Thu, 23 Feb 2023 15:11:22 +0000
Message-ID: <217830.rc1115833648@nixpkgs.nixlore.dev>
In-Reply-To: <217830.patch.ffd0990ad12e@nixpkgs.nixlore.dev>
References: <217830@nixpkgs.nixlore.dev> <217830.patch.ffd0990ad12e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217830#discussion_r1115833648
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mako/default.nix b/pkgs/applications/misc/mako/default.nix
> @@ -22,6 +22,15 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  preFixup =
> +    let
> +      # make sure busctl and jq are available
> +      runtimePath = lib.makeBinPath [ systemd jq ];
> +    in
> +    ''
> +      sed -i "2 i export PATH=${runtimePath}:\$PATH" $out/bin/makoctl

Any reason not to use a wrapper?

I guess this isn't that brittle since we're just adding a line at the top

Maybe also add `\n` at least to the end?

> When we use sed‘s “a” or “i” commands, it’s a good practice to precede the new content with a backslash.

https://www.baeldung.com/linux/insert-line-with-spaces-sed
