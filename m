From: "MatrixManAtYrService" <MatrixManAtYrService@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make pre-commit use venv's even for `meta` hooks
Date: Wed, 05 Jul 2023 14:15:01 +0000
Message-ID: <241698.rc1253177919@nixpkgs.nixlore.dev>
In-Reply-To: <241698@nixpkgs.nixlore.dev>
References: <241698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241698#discussion_r1253177919
X-GitHub-Login: MatrixManAtYrService
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pre-commit/meta-hook-rewiring.patch b/pkgs/tools/misc/pre-commit/meta-hook-rewiring.patch
> @@ -0,0 +1,182 @@
> [...]
> ++    on_disk = load_config_orig(path)
> ++    modified = replace_meta(on_disk)
> ++    return modified
> ++
> ++
> ++local_repo = {'repo': REPO_ROOT, 'rev': 'HEAD'}
> ++
> ++def replace_meta(config_in: Config) -> Config:

Typically, a user can just use the string "meta" to indicate a meta hook.  That string is then used by pre-commit to avoid certain steps that would be necessary for an external hook.

Here I modify the way pre-commit reads config from disk so that "meta" is replaced by the contents of the `REPO_ROOT` variable.  I've tested this with `REPO_ROOT` set to `/home/matt/src/pre-commit` (where I had cloned pre-commit by hand) and as long as that repo has these changes, it works.

The goal is to provide a derivation which includes these changes in `/nix/store` so that pre-commit always sees meta hooks as external repositories.  Except "external" in this case just means that they're provided by the pre-commit repo that lives in the nix store (something that we're downloading *anyway*, but which is not by-default considered as a source for hooks).
