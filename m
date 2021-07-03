From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lighthouse: initial lighthouse ethereum service
Date: Sat, 03 Jul 2021 06:41:16 +0000
Message-ID: <128984.rc663326742@nixpkgs.nixlore.dev>
In-Reply-To: <128984.rc663033922@nixpkgs.nixlore.dev>
References: <128984@nixpkgs.nixlore.dev> <128984.rc663033922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128984#discussion_r663326742
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lighthouse/default.nix b/pkgs/applications/blockchains/lighthouse/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  };
> +in
> +rustPlatform.buildRustPackage rec {
> +  pname = "lighthouse";
> +  version = "1.4.0";
> +
> +  src = fetchgit {
> +    url = "https://github.com/sigp/lighthouse.git";

`fetchFromGitHub` didn't work as lighthouse requires the git information to determin it's version. Without `leaveDotGit` tests fail.
