From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.importCargoLock: add support for git dependencies that use workspace inheritance
Date: Mon, 20 Feb 2023 03:53:52 +0000
Message-ID: <217232.rc1111431931@nixpkgs.nixlore.dev>
In-Reply-To: <217232.rc1111409548@nixpkgs.nixlore.dev>
References: <217232@nixpkgs.nixlore.dev> <217232.rc1111409548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217232#discussion_r1111431931
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/replace-workspace-values.py b/pkgs/build-support/rust/replace-workspace-values.py
> @@ -0,0 +1,57 @@
> [...]
> +
> +            merged_features = []
> +
> +            if crate_features is not None:
> +                merged_features.extend(crate_features)
> +
> +            if (workspace_features := workspace_copy.get("features")) is not None:
> +                merged_features.extend(workspace_features)

You know, when writing that, I was thinking to myself "if only Python had `or`." 😄
