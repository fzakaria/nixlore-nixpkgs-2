From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.miniaudio: 1.46 -> 1.50
Date: Tue, 21 Jun 2022 03:51:44 +0000
Message-ID: <178339.rc902137959@nixpkgs.nixlore.dev>
In-Reply-To: <178339.rc902117201@nixpkgs.nixlore.dev>
References: <178339@nixpkgs.nixlore.dev> <178339.rc902117201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178339#discussion_r902137959
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/miniaudio/default.nix b/pkgs/development/python-modules/miniaudio/default.nix
> @@ -11,15 +11,15 @@
> [...]
>    disabled = pythonOlder "3.6";
>  
>    src = fetchFromGitHub {
>      owner = "irmen";
>      repo = "pyminiaudio";
> -    rev = "v${version}";
> -    sha256 = "16llwmbbd9445rwhl4v66kf5zd7yl3a94zm9xyllq6ij7vnhg5jb";
> +    rev = "refs/tags/v${version}";

because of me, there was a few times where this would fail because people had a branch and a tag with the same name. And github fails the request in this case.

I added refs/tags because `fetchFromGitHub` pulls metadata from github releases, so we are guaranteed to have a tag with the same git-rev name
