From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kubernetes: freeform options
Date: Fri, 25 Aug 2023 10:09:59 +0000
Message-ID: <250538.rc1305470153@nixpkgs.nixlore.dev>
In-Reply-To: <250538.rc1305425340@nixpkgs.nixlore.dev>
References: <250538@nixpkgs.nixlore.dev> <250538.rc1305425340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250538#discussion_r1305470153
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/controller-manager.nix b/nixos/modules/services/cluster/kubernetes/controller-manager.nix
> @@ -1,109 +1,64 @@
> [...]
> +          <https://kubernetes.io/docs/reference/command-line-tools-reference/kube-controller-manager>.
> +        All attrs defined here translates directly to flags of syntax `--<name>="<value>"`
> +        which is provided as command line argument to the kube-controller-manager binary.
>        '';
> -      default = null;
> -      type = nullOr int;
> +      type = types.submodule {
> +        freeformType = attrsOf (oneOf [

While I agree that the eval time checks are nice, it isn't exactly for free - the cost is maintenance in nixpkgs, which should be balanced. And the sad truth is that all the many options in here didn't get maintained. For this reason, there were options here which had been completely removed by upstream (we didn't see it because our tests weren't touching them), and option defaults which differed from upstream defaults. I know I'm co-maintainer of this package/module, so that's partly my fault.

Unicorns and Rainbows: What I would like to work for with Kubernetes upstream instead, is to get `--config-check` flags on all binaries, which we can use for config validation rather than implementing it ourselves in nixpkgs.

Until we get unicorns: Can we perhaps add _some_ of the pre-existing options without re-adding _all_ of them? (to make the maintenance burden easier). E.g. Particularly those with enum types and stricter type checks than just strings are most valuable, I guess?
