From: "nuttycom" <nuttycom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a patch to allow `true-name` to build with current template-haskell.
Date: Sun, 01 Jan 2023 19:34:15 +0000
Message-ID: <208428.rc1059788050@nixpkgs.nixlore.dev>
In-Reply-To: <208428.rc1059594611@nixpkgs.nixlore.dev>
References: <208428@nixpkgs.nixlore.dev> <208428.rc1059594611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208428#discussion_r1059788050
X-GitHub-Login: nuttycom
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

I was hesitant to fetch this as a patch the patch for https://github.com/liyang/true-name/pull/4 is not sufficient to bring the state of the sources up to date, and it felt a bit weird to include a patch for a range of commits that spans different repositories, and which could potentially be broken by a branch being deleted from a forked repo; using an explicit patch file seemed safer in this particular case, but I can change it to a fetchpatch. I had actually originally implemented this using fetchpatch, but I also encountered problems because of a conflict between line endings, which I resolved by creating the manual patch file, but I can try to figure out how to fix that as part of the fetch.
