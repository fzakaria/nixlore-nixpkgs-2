From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter: Update grammars
Date: Sun, 21 May 2023 23:42:21 +0000
Message-ID: <232633.rc1199847106@nixpkgs.nixlore.dev>
In-Reply-To: <232633.patch.75ead0ee9c02@nixpkgs.nixlore.dev>
References: <232633@nixpkgs.nixlore.dev> <232633.patch.75ead0ee9c02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232633#discussion_r1199847106
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/update_impl.py b/pkgs/development/tools/parsing/tree-sitter/update_impl.py
> @@ -106,9 +106,23 @@ def fetchRepo() -> None:
> [...]
> +                        branch = jsonArg.get("branch")
> +                        branch_out = run_cmd(curl_github_args(
> +                            token,
> +                            url=f"https://api.github.com/repos/{quote(orga)}/{quote(repo)}/branches/{quote(branch)}"
> +                        ))
> +                        match curl_result(branch_out):
> +                            case {"commit": {"sha": commit_hash}}:
> +                                release = commit_hash

I think we can just do `f"refs/heads/{branch}"` here without the extra api request, `nix-prefetch-git` still outputs a sha as `rev` as expected, using the command from `nix_prefetch_git_args`

```console
$ nix-prefetch-git --quiet --no-deepClone --url https://github.com/derekstride/tree-sitter-sql --rev refs/heads/gh-pages
{
  "url": "https://github.com/derekstride/tree-sitter-sql",
  "rev": "721087c8819cda10ca37f974e914ab9be46b290f",
  "date": "2023-05-19T15:56:01+00:00",
  "path": "/nix/store/5mbri1m7rrwmvhzp5nz3bs1pdzj87fni-tree-sitter-sql",
  "sha256": "10njfi84b78z036bkgbrxnxgy9av9yprxq1p2zla87w0g6ixqva7",
  "fetchLFS": false,
  "fetchSubmodules": false,
  "deepClone": false,
  "leaveDotGit": false
}
```
