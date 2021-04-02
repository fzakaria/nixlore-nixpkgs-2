From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] kakoune: find plugins with GitHub's search API
Date: Fri, 02 Apr 2021 12:03:49 +0000
Message-ID: <118109.rc606206563@nixpkgs.nixlore.dev>
In-Reply-To: <118109.patch.e3e77fac9586@nixpkgs.nixlore.dev>
References: <118109@nixpkgs.nixlore.dev> <118109.patch.e3e77fac9586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118109#discussion_r606206563
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/pluginupdate.py b/maintainers/scripts/pluginupdate.py
> @@ -514,6 +543,14 @@ def update_plugins(editor: Editor):
> [...]
>  
> +    if args.search:
> +        results = search_github(editor)
> +        with open(args.input_file, "r") as f:
> +            lines = {line.strip("\n") for line in f.readlines()}
> +            for plugin in results.intersection(lines):
> +                results.remove(plugin)
> +            args.add_plugins.extend(results)

This can be `arg.add_plugins.extend(results - lines)`.
Also can be outside the `with` block.
