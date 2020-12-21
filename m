From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chroma: 0.8.1 -> 0.8.2
Date: Mon, 21 Dec 2020 12:08:11 +0000
Message-ID: <104494.rc546670843@nixpkgs.nixlore.dev>
In-Reply-To: <104494.rc540749398@nixpkgs.nixlore.dev>
References: <104494@nixpkgs.nixlore.dev> <104494.rc540749398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104494#discussion_r546670843
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/chroma/default.nix b/pkgs/tools/text/chroma/default.nix
> @@ -1,16 +1,32 @@
> [...]
> -    owner  = "alecthomas";
> -    repo   = "chroma";
> +  src = fetchgit {
> +    url    = "https://github.com/alecthomas/chroma.git";
>      rev    = "v${version}";
> -    sha256 = "1gwwfn26aipzzvyy466gi6r54ypfy3ylnbi8c4xwch9pkgw16w98";
> +    sha256 = "0q14i7gk6vlcfvqzp0h4qz4f27wnskgzshpkk2nw03nirdcjhpsd";
> +    leaveDotGit = true;

Switched back, has the slight downside that we have to enable `fetchSubmodules` as well to make `fetchFromGitHub` use `fetchgit`.
