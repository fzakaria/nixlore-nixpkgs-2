From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: cleanup of "inherit version;"
Date: Thu, 15 Jul 2021 07:23:08 +0000
Message-ID: <130196.rc670202403@nixpkgs.nixlore.dev>
In-Reply-To: <130196.patch.1e9baed56b85@nixpkgs.nixlore.dev>
References: <130196@nixpkgs.nixlore.dev> <130196.patch.1e9baed56b85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130196#discussion_r670202403
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/default.nix b/pkgs/shells/zsh/default.nix
> @@ -1,23 +1,19 @@
> [...]
> +  version = "5.8";
>  
>    src = fetchurl {
>      url = "mirror://sourceforge/zsh/zsh-${version}.tar.xz";
>      sha256 = "09yyaadq738zlrnlh1hd3ycj1mv3q5hh4xl1ank70mjnqm6bbi6w";
>    };
>  
> +  documentation = fetchurl {

If you're not using the `$documentation` bash variable, you shouldn't create it.
Please revert.
