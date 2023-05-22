From: "ghostbuster91" <ghostbuster91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter: Update grammars
Date: Mon, 22 May 2023 06:45:38 +0000
Message-ID: <232633.rc1200031210@nixpkgs.nixlore.dev>
In-Reply-To: <232633.rc1199847106@nixpkgs.nixlore.dev>
References: <232633@nixpkgs.nixlore.dev> <232633.rc1199847106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232633#discussion_r1200031210
X-GitHub-Login: ghostbuster91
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

Right, great :) this will simplify things.
