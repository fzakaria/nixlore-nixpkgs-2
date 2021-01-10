From: "storvik" <storvik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clpm: init at 0.3.5
Date: Sun, 10 Jan 2021 05:39:56 +0000
Message-ID: <108849.rc554514982@nixpkgs.nixlore.dev>
In-Reply-To: <108849.rc554445097@nixpkgs.nixlore.dev>
References: <108849@nixpkgs.nixlore.dev> <108849.rc554445097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108849#discussion_r554514982
X-GitHub-Login: storvik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/clpm/default.nix b/pkgs/development/tools/clpm/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pname = "clpm";
> +  version = "0.3.5";
> +
> +  src = fetchgit {
> +    rev = "v${version}";
> +    url = "https://gitlab.common-lisp.net/clpm/clpm";
> +    sha256 = "0jivnnp3z148yf4c2nzzr5whz76w5kjhsb97z2vs5maiwf79y2if";
> +    fetchSubmodules = true;

I can use `fetchFromGitHub` and then set `githubBase = "gitlab.common-lisp.net"`, but don't know if that's any better than `fethgit`? It seems like `fetchFromGitLab` could be rewritten to be pretty similar to it's [GitHub equivalent](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchgithub/default.nix). I can look into rewriting `fetchFromGitLab`, need some projects to make me more comfortable with nix. Should we just use `fetchgit` for now?
