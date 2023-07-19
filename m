From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.path.splitRoot`: init
Date: Wed, 19 Jul 2023 15:37:45 +0000
Message-ID: <244358.rc1268256680@nixpkgs.nixlore.dev>
In-Reply-To: <244358.patch.d7bf0d777a0e@nixpkgs.nixlore.dev>
References: <244358@nixpkgs.nixlore.dev> <244358.patch.d7bf0d777a0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244358#discussion_r1268256680
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -271,6 +271,46 @@ in /* No rec! Add dependencies on this file at the top. */ {
>                second argument: "${toString path2}" with root "${toString path2Deconstructed.root}"'';
>          joinRelPath components;
>  
> +  /*
> +  Split the filesystem root from a path.
> +  The result is an attribute set with these attributes:
> +
> +  - `root`: The filesystem root of the path, meaning that this directory has no parent directory.

It's unfortunate that this concept does not have Nix documentation yet.
 - https://github.com/NixOS/nix/issues/8718
 
 (no action required now)
