From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Sat, 21 Oct 2023 12:48:00 +0000
Message-ID: <122608.rc1367724020@nixpkgs.nixlore.dev>
In-Reply-To: <122608.rc985534353@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev> <122608.rc985534353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r1367724020
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/flatten-references-graph/src/flatten_references_graph/__main__.py b/pkgs/build-support/flatten-references-graph/src/flatten_references_graph/__main__.py
> @@ -0,0 +1,48 @@
> [...]
> +def main_impl(file_path):
> +    debug(f"loading json from {file_path}")
> +
> +    data = load_json(file_path)
> +
> +    # These are required
> +    references_graph = data["graph"]
> +    pipeline = data["pipeline"]

Would you mind giving an example of how l could use a named tuple here? 

Are you suggesting to validate the structure of these to values? I’d be happy to add this if you can recommend a schema validation library which can be used to validate complex data structures
