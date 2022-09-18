From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] neovimUtils: put optional plugins in incorrect folder
Date: Sun, 18 Sep 2022 16:41:34 +0000
Message-ID: <191733.rc973746931@nixpkgs.nixlore.dev>
In-Reply-To: <191733.patch.64a3abe18095@nixpkgs.nixlore.dev>
References: <191733@nixpkgs.nixlore.dev> <191733.patch.64a3abe18095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191733#discussion_r973746931
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-utils.nix b/pkgs/applications/editors/vim/plugins/vim-utils.nix
> @@ -421,7 +421,7 @@ rec {
>  
>    # figures out which python dependencies etc. is needed for one vim package
>    requiredPluginsForPackage = { start ? [], opt ? []}:
> -    start ++ opt;
> +    (map (p: { plugin = p; optional = false; }) start) ++ (map (p: { plugin = p; optional = true; }) opt);

I am not sure you need to change this: we want to collect all the transitive dependencies. I think the test should pass if you leave it untouched.
