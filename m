From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-neat: init at 2.0.3
Date: Mon, 02 Oct 2023 19:20:19 +0000
Message-ID: <258395.rc1343066930@nixpkgs.nixlore.dev>
In-Reply-To: <258395@nixpkgs.nixlore.dev>
References: <258395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258395#discussion_r1343066930
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubectl-neat/default.nix b/pkgs/applications/networking/cluster/kubectl-neat/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  nativeBuildInputs = [
> +    pkgs.bash
> +  ];
> +
> +  postBuild = ''
> +    # Replace path to bash in a script
> +    # Without this change, there's a problem when running tests
> +    sed 's,#!/bin/bash,#!${pkgs.bash}/bin/bash,' -i test/kubectl-stub

```suggestion
    sed 's,#!/bin/bash,#!${bash}/bin/bash,' -i test/kubectl-stub
```
