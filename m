From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] portmod: init at 2.0_beta7
Date: Fri, 18 Sep 2020 17:09:04 +0000
Message-ID: <98093.rc491082345@nixpkgs.nixlore.dev>
In-Reply-To: <98093.patch.9c17a5448b66@nixpkgs.nixlore.dev>
References: <98093@nixpkgs.nixlore.dev> <98093.patch.9c17a5448b66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98093#discussion_r491082345
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/patool/default.nix b/pkgs/development/python-modules/patool/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  version = "1.12";
> +
> +  #pypi doesn't have test data
> +  src = fetchFromGitHub {
> +    owner = "wummel";
> +    repo = pname;
> +    rev = "upstream/${version}";
> +    sha256 = "Xv4aCUnLi+b1T29tuKRADTIWwK2dO8iDP/D7UfU5mWw=";

There's still a preference to having base32 hashes within nixpkgs to ease the upgrade process for users with holder versions of the nix cli.

You can use `nix-hash --to-base32 <hash>` to convert the hash into the related base32 hash.

For more details refer to: https://github.com/NixOS/nixpkgs/pull/89308#issuecomment-636927054 #89275
