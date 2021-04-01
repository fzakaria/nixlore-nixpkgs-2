From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] Support more FUSE packages on Darwin
Date: Thu, 01 Apr 2021 18:57:30 +0000
Message-ID: <118269.rc605879111@nixpkgs.nixlore.dev>
In-Reply-To: <118269.patch.6382f577bbb2@nixpkgs.nixlore.dev>
References: <118269@nixpkgs.nixlore.dev> <118269.patch.6382f577bbb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118269#discussion_r605879111
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/jmtpfs/default.nix b/pkgs/tools/filesystems/jmtpfs/default.nix
> @@ -12,14 +12,20 @@ stdenv.mkDerivation {
>      owner = "JasonFerrara";
>    };
>  
> +  # Fix Darwin build (https://github.com/JasonFerrara/jmtpfs/pull/12)
> +  patches = lib.optional stdenv.isDarwin (fetchpatch {

Can we apply this unconditionally?
