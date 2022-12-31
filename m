From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a patch to allow `true-name` to build with current template-haskell.
Date: Sat, 31 Dec 2022 06:16:16 +0000
Message-ID: <208428.rc1059594611@nixpkgs.nixlore.dev>
In-Reply-To: <208428.patch.2d3c98f2a3c2@nixpkgs.nixlore.dev>
References: <208428@nixpkgs.nixlore.dev> <208428.patch.2d3c98f2a3c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208428#discussion_r1059594611
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2370,4 +2370,11 @@ self: super: {
> [...]
>  
>    html-charset = dontCheck super.html-charset;
> +
> +  # true-name-0.1.0.4 has been tagged, but has not been released to Hackage.
> +  # Also, beyond 0.1.0.4 an additional patch is required to make true-name
> +  # compatible with current versions of template-haskell
> +  # https://github.com/liyang/true-name/pull/4
> +  true-name = appendPatch ./patches/true-name.patch

We try not to carry around patches in Nixpkgs if at all possible.

Could you fetch this patch with `fetchpatch`?  There should be a bunch of examples of that in this file.
