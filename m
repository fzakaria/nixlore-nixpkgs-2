From: "pjjw" <pjjw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elfutils: 0.180 -> 0.182, fix building under musl
Date: Tue, 26 Jan 2021 00:20:30 +0000
Message-ID: <110405.rc564131020@nixpkgs.nixlore.dev>
In-Reply-To: <110405.rc564120191@nixpkgs.nixlore.dev>
References: <110405@nixpkgs.nixlore.dev> <110405.rc564120191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110405#discussion_r564131020
X-GitHub-Login: pjjw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19397,6 +19397,10 @@ in
>  
>    musl = callPackage ../os-specific/linux/musl { };
>  
> +  musl-fts = callPackage ../os-specific/linux/musl-fts { };
> +  musl-obstack = callPackage ../os-specific/linux/musl-obstack { };
> +  obstack = if stdenv.hostPlatform.isMusl then musl-obstack else null;

SGTM, did that copying the way BSD FTS was done but i agree it's kind of specious. I'll ditch it.
