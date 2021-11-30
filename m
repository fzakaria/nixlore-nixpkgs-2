From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shellcheck: add override for newer version
Date: Tue, 30 Nov 2021 00:50:36 +0000
Message-ID: <147780.rc758846786@nixpkgs.nixlore.dev>
In-Reply-To: <147780.rc758832183@nixpkgs.nixlore.dev>
References: <147780@nixpkgs.nixlore.dev> <147780.rc758832183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147780#discussion_r758846786
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15259,7 +15259,9 @@ with pkgs;
>      shards_0_16
>      shards;
>  
> -  shellcheck = callPackage ../development/tools/shellcheck {};
> +  shellcheck = callPackage ../development/tools/shellcheck {
> +    haskellPackages.ShellCheck = haskellPackages.ShellCheck_0_8_0;

Seems alright, the shellcheck expression could probably use a refactor, but that can be done another time (by someone else).
