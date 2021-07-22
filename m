From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-gitignore: fix evaluation when .gitignore contains \#
Date: Thu, 22 Jul 2021 16:15:52 +0000
Message-ID: <130643.rc674958849@nixpkgs.nixlore.dev>
In-Reply-To: <130643.rc673943185@nixpkgs.nixlore.dev>
References: <130643@nixpkgs.nixlore.dev> <130643.rc673943185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130643#discussion_r674958849
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/nix-gitignore/default.nix b/pkgs/build-support/nix-gitignore/default.nix
> @@ -41,6 +41,9 @@ in rec {
>          let split = match "^(!?)(.*)" l;
>          in [(elemAt split 1) (head split == "!")];
>  
> +      # regex -> regex
> +      handleHashes = replaceStrings ["\\#"] ["#"];

If I create a file `foo#bar#baz` and add `foo\#bar\#baz` to .gitignore, the file is ignored by both git and nix-gitignore.
