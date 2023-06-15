From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: fetchgit -> fetchzip (git.kernel.org)
Date: Thu, 15 Jun 2023 14:56:21 +0000
Message-ID: <237920.rc1231146861@nixpkgs.nixlore.dev>
In-Reply-To: <237920.patch.3d6942c9a49e@nixpkgs.nixlore.dev>
References: <237920@nixpkgs.nixlore.dev> <237920.patch.3d6942c9a49e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237920#discussion_r1231146861
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-linux-procfs/default.nix b/pkgs/development/python-modules/python-linux-procfs/default.nix
> @@ -1,13 +1,12 @@
> [...]
>    version = "0.6.3";
>  
> -  src = fetchgit {
> -    url = "https://git.kernel.org/pub/scm/libs/python/${pname}/${pname}.git";
> -    rev = "v${version}";
> -    hash = "sha256-PPgMlL9oj4HYUsr444ZrGo1LSZBl9hL5SE98IASUpbc=";
> +  src = fetchzip {
> +    url = "https://git.kernel.org/pub/scm/libs/python/${pname}/${pname}.git/snapshot/${pname}-v${version}.tar.gz";

```suggestion
    url = "https://git.kernel.org/pub/scm/libs/python/python-linux-procfs/python-linux-procfs.git/snapshot/python-linux-procfs-v${version}.tar.gz";
```
nit
