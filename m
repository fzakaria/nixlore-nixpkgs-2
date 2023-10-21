From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Sat, 21 Oct 2023 16:22:31 +0000
Message-ID: <122608.rc1367755569@nixpkgs.nixlore.dev>
In-Reply-To: <122608.rc985564022@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev> <122608.rc985564022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r1367755569
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/flatten-references-graph/src/flatten_references_graph/split_paths.py b/pkgs/build-support/flatten-references-graph/src/flatten_references_graph/split_paths.py
> @@ -0,0 +1,226 @@
> [...]
> +    debug("____")
> +    debug("split_paths:", split_paths)
> +    debug("graph_in:", graph_in)
> +
> +    if DEBUG_PLOT:
> +        global call_count
> +        graph_name_prefix = f"split_paths_{call_count}_"
> +        call_count += 1

`call_count` is use, on line 93 just above

`graph_name_prefix` is then used in multiple times below (only if `DEBUG_PLOT` is enabled )

we need unique name for each call since we are [generating and saving images of the grapshs](https://github.com/NixOS/nixpkgs/pull/122608/files#diff-6bf554b00f6a3f75421b7b7cfa75a0b22a991f553856f4e965a8bf5d541d538eR38-R45) and we want new image for each call
