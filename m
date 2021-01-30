From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libxslt: use python3 on darwin
Date: Sat, 30 Jan 2021 00:03:52 +0000
Message-ID: <111212.rc567157643@nixpkgs.nixlore.dev>
In-Reply-To: <111212.rc567133438@nixpkgs.nixlore.dev>
References: <111212@nixpkgs.nixlore.dev> <111212.rc567133438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111212#discussion_r567157643
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15555,7 +15555,7 @@ in
>    libxmp = callPackage ../development/libraries/libxmp { };
>  
>    libxslt = callPackage ../development/libraries/libxslt {
> -    python = if stdenv.isDarwin then python2 else python3;
> +    python = python3;

Hmm, `libxml2` has `python?isPy2` checks, and `libxslt` depends on python bits in `libxml2`. I don't think I can properly untangle this without breaking something along the way. Even renaming `python` to `python3` in inputs can break somebody's overlay.
