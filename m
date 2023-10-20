From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bzip2, zstd: Add enableStatic option
Date: Fri, 20 Oct 2023 20:00:23 +0000
Message-ID: <243161.rc1367440489@nixpkgs.nixlore.dev>
In-Reply-To: <243161.rc1320877942@nixpkgs.nixlore.dev>
References: <243161@nixpkgs.nixlore.dev> <243161.rc1320877942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243161#discussion_r1367440489
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
> @@ -29,7 +29,7 @@ in rec {
>    cctools_ = darwin.cctools;
>  
>    # Avoid debugging larger changes for now.
> -  bzip2_ = bzip2.override (args: { linkStatic = true; });
> +  bzip2_ = bzip2.override (args: { enableStatic = true; disableShared = true; });

Ah yes, definitely. Fixed.
