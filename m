From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: fetchgit -> fetchzip (git.kernel.org)
Date: Thu, 15 Jun 2023 14:58:08 +0000
Message-ID: <237920.rc1231151869@nixpkgs.nixlore.dev>
In-Reply-To: <237920.patch.bd4ed87d96c4@nixpkgs.nixlore.dev>
References: <237920@nixpkgs.nixlore.dev> <237920.patch.bd4ed87d96c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237920#discussion_r1231151869
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tuna/default.nix b/pkgs/os-specific/linux/tuna/default.nix
> @@ -16,10 +16,9 @@ buildPythonApplication rec {
> [...]
> -    rev = "v${version}";
> -    sha256 = "sha256-lRHlbdCQ0NcjcWgLvCze67kN8NsK0f5RmKfPbkHhk78=";
> +  src = fetchzip {
> +    url = "https://git.kernel.org/pub/scm/utils/${pname}/${pname}.git/snapshot/tuna-v0.15.tar.gz";
> +    sha256 = "MwyLBwKz5ur1sBXHiCLq/Nq2u5aaiC+KzXqvGBmQii8=";
>    };
>  
>    patchPhase = ''

```suggestion
  postPatch = ''
```
unrelated to the PR but should be changed
