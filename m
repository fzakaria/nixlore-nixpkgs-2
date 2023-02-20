From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.importCargoLock: add support for git dependencies that use workspace inheritance
Date: Mon, 20 Feb 2023 04:03:39 +0000
Message-ID: <217232.rc1111435457@nixpkgs.nixlore.dev>
In-Reply-To: <217232.patch.838ec97df739@nixpkgs.nixlore.dev>
References: <217232@nixpkgs.nixlore.dev> <217232.patch.838ec97df739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217232#discussion_r1111435457
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/replace-workspace-values.py b/pkgs/build-support/rust/replace-workspace-values.py
> @@ -0,0 +1,51 @@
> [...]
> +        elif section == "package":
> +            table[key] = replaced = workspace_copy
> +
> +
> +def replace_dependencies(root):
> +    for key in ["dependencies", "dev-dependencies", "build-dependencies"]:
> +        if key in root:
> +            for k, v in root[key].items():

```suggestion
            for k in root[key].keys():
```
