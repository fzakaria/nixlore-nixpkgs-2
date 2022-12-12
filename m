From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Mon, 12 Dec 2022 19:36:28 +0000
Message-ID: <205190.rc1046303075@nixpkgs.nixlore.dev>
In-Reply-To: <205190.rc1044906316@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.rc1044906316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1046303075
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path.nix b/lib/path.nix
> @@ -0,0 +1,174 @@
> [...]
> +      ) componentCount;
> +
> +  # joins subpath components together
> +  joinSubpath = components:
> +    "./" +
> +    # An empty string is not a valid subpath, so we need to return a `.` when we have no components
> +    (if components == [] then "."
> +    else concatStringsSep "/" components);

Eh I think it's not a problem to have extra comments. I introduced this comment because originally I implemented it as just `concatStringsSep "/"` but then I noticed how `.` doesn't work, so I added this special case. It's not obvious that "" is not a valid relative path.

I'm adding your extra comment though
