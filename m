From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gittyup: init at 1.1.0
Date: Thu, 02 Jun 2022 16:51:40 +0000
Message-ID: <171694.rc888177942@nixpkgs.nixlore.dev>
In-Reply-To: <171694.rc886225564@nixpkgs.nixlore.dev>
References: <171694@nixpkgs.nixlore.dev> <171694.rc886225564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171694#discussion_r888177942
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gittyup/default.nix b/pkgs/applications/version-management/gittyup/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +  pname = "gittyup";
> +  version = "1.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Murmele";
> +    repo = "Gittyup";
> +    rev = "gittyup_v${version}";
> +    fetchSubmodules = true;

We definitely do not want to accidentally use anything from the [these vendored dependencies](https://github.com/Murmele/Gittyup/blob/master/.gitmodules#L1-L12). They are all security related especially openssl and if I am not mistaken git at least has nixos specific patches.

I think the only option we have is to symlink our source code to the locations since upstream has no support for compiling against system libraries which is a shame.
