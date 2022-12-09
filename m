From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Fri, 09 Dec 2022 23:13:08 +0000
Message-ID: <205190.rc1044905230@nixpkgs.nixlore.dev>
In-Reply-To: <205190.r1211379176@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.r1211379176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1044905230
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path.nix b/lib/path.nix
> @@ -0,0 +1,174 @@
> [...]
> +      else genList (index:
> +        let
> +          # To get to the element we need to add the number of parts we skip and
> +          # multiply by two due to the interleaved layout of `parts`
> +          value = elemAt parts ((skipStart + index) * 2);
> +        in
> +
> +        # We don't support ".." components, see ./path-design.md

In case you move the design document.
```suggestion
        # We don't support ".." components, see ./path.md
```
