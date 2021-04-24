From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-review: 2.0.0 -> 2.1.0
Date: Sat, 24 Apr 2021 16:23:32 +0000
Message-ID: <120485.rc619679073@nixpkgs.nixlore.dev>
In-Reply-To: <120485.rc619630638@nixpkgs.nixlore.dev>
References: <120485@nixpkgs.nixlore.dev> <120485.rc619630638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120485#discussion_r619679073
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-review/default.nix b/pkgs/applications/version-management/git-review/default.nix
> @@ -1,26 +1,38 @@
> [...]
> +    setuptools # implicit dependency, used to get package version through pkg_resources
> +  ];
>  
> -  # Don't do tests because they require gerrit which is not packaged
> +  # Don't run tests because they pull in external dependencies
> +  # (a specific build of gerrit + maven plugins), and I haven't figured
> +  # out how to work around this yet.
>    doCheck = false;

Thanks, I'll add this.
