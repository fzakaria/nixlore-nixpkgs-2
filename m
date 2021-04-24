From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-review: 2.0.0 -> 2.1.0
Date: Sat, 24 Apr 2021 09:03:28 +0000
Message-ID: <120485.rc619630638@nixpkgs.nixlore.dev>
In-Reply-To: <120485.patch.f3a2bf7109ca@nixpkgs.nixlore.dev>
References: <120485@nixpkgs.nixlore.dev> <120485.patch.f3a2bf7109ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120485#discussion_r619630638
X-GitHub-Login: fabaff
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

`pythonImportsCheck` is an additional safe-guard.

```suggestion
  # out how to work around this yet.
  doCheck = false;
  
  pythonImportsCheck = [ "git_review" ];
```
