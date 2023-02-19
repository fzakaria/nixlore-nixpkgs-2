From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.importCargoLock: add support for git dependencies that use workspace inheritance
Date: Sun, 19 Feb 2023 23:05:35 +0000
Message-ID: <217232.rc1111339941@nixpkgs.nixlore.dev>
In-Reply-To: <217232.patch.838ec97df739@nixpkgs.nixlore.dev>
References: <217232@nixpkgs.nixlore.dev> <217232.patch.838ec97df739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217232#discussion_r1111339941
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/replace-workspace-values.py b/pkgs/build-support/rust/replace-workspace-values.py
> @@ -0,0 +1,43 @@
> [...]
> +
> +        workspace_copy = workspace_manifest["workspace"][section][key]
> +
> +        if section == "dependencies":
> +            if isinstance(workspace_copy, str):
> +                replaced["version"] = workspace_copy
> +            else:
> +                replaced.update(workspace_copy)

> [`features`](https://doc.rust-lang.org/cargo/reference/features.html) declared in this table are additive with the `features` from `[dependencies]`

We should probably handle this

https://doc.rust-lang.org/cargo/reference/workspaces.html#the-dependencies-table
