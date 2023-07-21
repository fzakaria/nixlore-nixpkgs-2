From: "DPDmancul" <DPDmancul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter: Improve update script, update grammars
Date: Fri, 21 Jul 2023 21:07:01 +0000
Message-ID: <244696.rc1271111940@nixpkgs.nixlore.dev>
In-Reply-To: <244696.patch.2ac8874f7d0c@nixpkgs.nixlore.dev>
References: <244696@nixpkgs.nixlore.dev> <244696.patch.2ac8874f7d0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244696#discussion_r1271111940
X-GitHub-Login: DPDmancul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/update_impl.py b/pkgs/development/tools/parsing/tree-sitter/update_impl.py
> @@ -213,7 +230,7 @@ def fetchAndCheckTreeSitterRepos() -> None:
>  
>  match mode:
>      case "fetch-repo":
> -        fetchRepo()
> +        fetchRepo(MIN_TIMESTAMP)

No big impact, but it could be better to pass the already parsed timestamp, instead of passing the string and recomputing it each time
