From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: fetchgit -> fetchzip (git.kernel.org)
Date: Thu, 15 Jun 2023 14:57:51 +0000
Message-ID: <237920.rc1231150729@nixpkgs.nixlore.dev>
In-Reply-To: <237920.patch.bd4ed87d96c4@nixpkgs.nixlore.dev>
References: <237920@nixpkgs.nixlore.dev> <237920.patch.bd4ed87d96c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237920#discussion_r1231150729
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tuna/default.nix b/pkgs/os-specific/linux/tuna/default.nix
> @@ -16,10 +16,9 @@ buildPythonApplication rec {
> [...]
>    version = "0.15";
>  
> -  src = fetchgit {
> -    url = "https://git.kernel.org/pub/scm/utils/${pname}/${pname}.git";
> -    rev = "v${version}";
> -    sha256 = "sha256-lRHlbdCQ0NcjcWgLvCze67kN8NsK0f5RmKfPbkHhk78=";
> +  src = fetchzip {
> +    url = "https://git.kernel.org/pub/scm/utils/${pname}/${pname}.git/snapshot/tuna-v0.15.tar.gz";

```suggestion
    url = "https://git.kernel.org/pub/scm/utils/tuna/tuna.git/snapshot/tuna-v${version}.tar.gz";
```
