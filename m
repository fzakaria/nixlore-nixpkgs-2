From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.gnupg: provisioning GnuPG-protected secrets through the Nix store
Date: Thu, 08 Oct 2020 13:36:40 +0000
Message-ID: <93659.rc501726232@nixpkgs.nixlore.dev>
In-Reply-To: <93659.rc500631930@nixpkgs.nixlore.dev>
References: <93659@nixpkgs.nixlore.dev> <93659.rc500631930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93659#discussion_r501726232
X-GitHub-Login: ju1m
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

Done in https://github.com/NixOS/nixpkgs/pull/100031, thanks.
