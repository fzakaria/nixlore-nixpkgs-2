From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hikari: init at 2.0.0.dev124
Date: Sun, 21 May 2023 11:09:13 +0000
Message-ID: <232557.rc1199744983@nixpkgs.nixlore.dev>
In-Reply-To: <232557.rc1199572679@nixpkgs.nixlore.dev>
References: <232557@nixpkgs.nixlore.dev> <232557.rc1199572679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232557#discussion_r1199744983
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hikari/default.nix b/pkgs/development/python-modules/hikari/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  version = "2.0.0.dev119";
> +
> +  src = fetchFromGitHub {
> +    owner = "hikari-py";
> +    repo = "hikari";
> +    rev = version;
> +    hash = "sha256-4uMY0NZaLxl52Wl471xQ6JqWWVW5QzMOyrXeVaZltfo=";
> +    leaveDotGit = true;

I don't see how nix-update can update a custom string aside the rev, hash and the packagers strings. Could you point to the right parameters? 

The issue here is to store the Sha beside the version tag, so replace it in the `about.py` so that there is no dependency to `leaveDotGit` as it may break on pushes.
Another option could be ofc to not use version tag, use the tagged Sha and use this in the about.py too, then a comment to always use Shas would also be enough.
