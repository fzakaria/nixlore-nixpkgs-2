From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.gnupg: provisioning GnuPG-protected secrets through the Nix store
Date: Tue, 06 Oct 2020 22:29:14 +0000
Message-ID: <93659.rc500631930@nixpkgs.nixlore.dev>
In-Reply-To: <93659@nixpkgs.nixlore.dev>
References: <93659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93659#discussion_r500631930
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg/22.nix b/pkgs/tools/security/gnupg/22.nix
> @@ -69,6 +69,9 @@ stdenv.mkDerivation rec {
>  
>      # add gpg2 symlink to make sure git does not break when signing commits
>      ln -s $out/bin/gpg $out/bin/gpg2
> +
> +    # Make libexec tools available in PATH
> +    ln -s -t $out/bin $out/libexec/*

You could separate this change out into it's own PR, to give this a better chance of being merged, since I'm assuming this is what is causing the hundreds of rebuilds
