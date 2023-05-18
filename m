From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap: point bootstrap sources to tarballs.nixos.org
Date: Thu, 18 May 2023 08:58:54 +0000
Message-ID: <232576.rc1197578264@nixpkgs.nixlore.dev>
In-Reply-To: <232576.patch.cede8c0f3bb6@nixpkgs.nixlore.dev>
References: <232576@nixpkgs.nixlore.dev> <232576.patch.cede8c0f3bb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232576#discussion_r1197578264
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/make-bootstrap-sources.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/make-bootstrap-sources.nix
> @@ -9,23 +8,30 @@
> [...]
>      inherit rev;
> -    sha256 = "sha256-ZRG0k49MxL1UTZhuMTvPoEprdSpJRNVy8QhLE6k+etg=";
> +    sha256 = "sha256-FpMp7z+B3cR3LkQ+PooH/b1/NlxH8NHVJNWifaPWt4U=";
>      fetchSubmodules = true;
>      postFetch = ''
> +      # Seed binaries will be fetched separately
> +      echo "Removing seed binaries"
> +      rm -rf $out/bootstrap-seeds/*

nice. :+1: 

I was confused why the sha256 was changing for a second
