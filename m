From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Mon, 03 Oct 2022 08:55:46 +0000
Message-ID: <122608.rc985534353@nixpkgs.nixlore.dev>
In-Reply-To: <122608.r1128002594@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev> <122608.r1128002594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r985534353
X-GitHub-Login: utdemir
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

I wish I knew the shape of these values, they do look important. Usually I find it useful to convert them to [`namedtuple`'s](https://docs.python.org/3/library/collections.html#collections.namedtuple) as soon as I can, so it's obvious what they are by looking at them.
