From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.importCargoLock: add support for git dependencies that use workspace inheritance
Date: Mon, 20 Feb 2023 23:25:31 +0000
Message-ID: <217232.rc1112389311@nixpkgs.nixlore.dev>
In-Reply-To: <217232.rc1112371553@nixpkgs.nixlore.dev>
References: <217232@nixpkgs.nixlore.dev> <217232.rc1112371553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217232#discussion_r1112389311
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/replace-workspace-values.py b/pkgs/build-support/rust/replace-workspace-values.py
> @@ -0,0 +1,84 @@
> [...]
> +def main() -> None:
> +    crate_manifest = load_file(sys.argv[1])
> +    workspace_manifest = load_file(sys.argv[2])["workspace"]
> +
> +    if "workspace" in crate_manifest:
> +        return
> +
> +    orig_crate_manifest = copy.deepcopy(crate_manifest)

Fair, not sure what I was thinking there 😕
