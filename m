From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] revive: init at 1.2.1
Date: Thu, 30 Jun 2022 07:30:13 +0000
Message-ID: <176812.rc910697744@nixpkgs.nixlore.dev>
In-Reply-To: <176812.patch.1321d086fa38@nixpkgs.nixlore.dev>
References: <176812@nixpkgs.nixlore.dev> <176812.patch.1321d086fa38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176812#discussion_r910697744
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/revive/default.nix b/pkgs/development/tools/revive/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-eQE0kkiDynVoPqldQD3cHCxC0Q94gSdkbMFy9y6Rqp4=";
> +    # populate values that require us to use git. By doing this in postFetch we
> +    # can delete .git afterwards and maintain better reproducibility of the src.
> +    leaveDotGit = true;
> +    postFetch = ''
> +      date -u '+%Y-%m-%d %H:%M UTC' > $out/DATE

this is going to cause issues. you need to generate the date via the commit date since that wont change

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/tools/admin/syft/default.nix#L18-L19
