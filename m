From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-language-server: init at 0.1.0.0
Date: Thu, 25 Jun 2020 12:46:23 +0000
Message-ID: <91279.rc445529704@nixpkgs.nixlore.dev>
In-Reply-To: <91279.rc445445170@nixpkgs.nixlore.dev>
References: <91279@nixpkgs.nixlore.dev> <91279.rc445445170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91279#discussion_r445529704
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1507,5 +1507,39 @@ self: super: {
> [...]
> +      # specific versions required
> +      ormolu = super.ormolu_0_0_5_0;
> +      lsp-test = self.lsp-test_0_11_0_2;
> +      # hls uses a forked ghcide
> +      ghcide = self.hls-ghcide;
> +      # requires the actual git to run tests, not the git haskell package
> +      # this is a dirty workaround, but I can't see any other way
> +      git = pkgs.git;

Ah, I'm sorry, I didn't mean that you need to be less negative in the comments, but just that `git = pkgs.git` isn't really a workaround.  It's just what you have to do, and it's basically the only way to do it (without adding some more logic in `callPackage` / `override`).

(If anything, I think there deserves to be _more_ negativity in the comments in nixpkgs, haha.  I know that I am sometimes cursing when working on nixpkgs stuff!)
