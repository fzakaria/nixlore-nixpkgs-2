From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/orphans: add utility functions to find orphan packages
Date: Wed, 10 Nov 2021 18:36:45 +0000
Message-ID: <145296.rc746878516@nixpkgs.nixlore.dev>
In-Reply-To: <145296.rc746790881@nixpkgs.nixlore.dev>
References: <145296@nixpkgs.nixlore.dev> <145296.rc746790881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145296#discussion_r746878516
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/orphans.nix b/lib/orphans.nix
> @@ -0,0 +1,43 @@
> [...]
> +in
> +rec {
> +  hasMaintainer = p:
> +    assert (assertMsg (isDerivation p) "hasMaintainer must receive a package");
> +    (
> +       (hasAttr "meta" p)
> +    && (hasAttr "maintainers" p.meta)
> +    && (length p.meta.maintainers > 0)

Much better
