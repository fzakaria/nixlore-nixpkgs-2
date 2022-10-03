From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Mon, 03 Oct 2022 08:47:22 +0000
Message-ID: <122608.rc985526530@nixpkgs.nixlore.dev>
In-Reply-To: <122608.r1128002594@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev> <122608.r1128002594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r985526530
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/flatten-references-graph/src/flatten_references_graph/__main__.py b/pkgs/build-support/flatten-references-graph/src/flatten_references_graph/__main__.py
> @@ -0,0 +1,48 @@
> [...]
> +    data = load_json(file_path)
> +
> +    # These are required
> +    references_graph = data["graph"]
> +    pipeline = data["pipeline"]
> +
> +    # This is optional
> +    exclude_paths = data.get("exclude_paths")

Instead of having the possible values of `None`, `[]`, `[...]`; I'd probably go with `data.get("exclude_paths", [])`; so we always have a list. As far as I know we don't need to distinguish between `[]` and `None` so defaulting to empty list is one fewer case to deal with.
