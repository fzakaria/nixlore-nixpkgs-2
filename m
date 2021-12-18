From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/*: split docs build
Date: Sat, 18 Dec 2021 18:54:47 +0000
Message-ID: <149532.rc771854651@nixpkgs.nixlore.dev>
In-Reply-To: <149532.rc771844038@nixpkgs.nixlore.dev>
References: <149532@nixpkgs.nixlore.dev> <149532.rc771844038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149532#discussion_r771854651
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/mergeJSON.py b/nixos/lib/make-options-doc/mergeJSON.py
> @@ -0,0 +1,71 @@
> [...]
> +        return result
> +    def __eq__(self, other):
> +        return type(self) is type(other) and self.path == other.path
> +
> +Option = collections.namedtuple('Option', ['name', 'value'])
> +
> +# pivot a dict of options keyed by their display name to a dict keyed by their path
> +def pivot(options):

added some type annotations and mypy seems to like them, but we're not python exports. are these sufficient?
