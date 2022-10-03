From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Mon, 03 Oct 2022 08:49:43 +0000
Message-ID: <122608.rc985528817@nixpkgs.nixlore.dev>
In-Reply-To: <122608.r1128002594@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev> <122608.r1128002594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r985528817
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/flatten-references-graph/src/flatten_references_graph/lib.py b/pkgs/build-support/flatten-references-graph/src/flatten_references_graph/lib.py
> @@ -0,0 +1,329 @@
> [...]
> +c = igraph.configuration.init()
> +# App used to open the plots when DEBUG_PLOT_SAVE_BASE_NAME is not set.
> +c["apps.image_viewer"] = os.environ.get("DEBUG_PLOT_IMAGE_VIEWER", "gwenview")
> +
> +
> +def debug(*args, **kwargs):
> +    if DEBUG:
> +        print(*args, file=sys.stderr, **kwargs)

I'd probably go with Python's [`logging` module](https://docs.python.org/3/library/logging.html) as it already comes with this machinery and more but no big deal.
