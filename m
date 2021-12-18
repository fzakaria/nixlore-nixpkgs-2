From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/*: split docs build
Date: Sat, 18 Dec 2021 18:33:55 +0000
Message-ID: <149532.rc771852858@nixpkgs.nixlore.dev>
In-Reply-To: <149532.rc771844289@nixpkgs.nixlore.dev>
References: <149532@nixpkgs.nixlore.dev> <149532.rc771844289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149532#discussion_r771852858
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/mergeJSON.py b/nixos/lib/make-options-doc/mergeJSON.py
> @@ -0,0 +1,71 @@
> [...]
> +            # ignore types of placeholder options
> +            if ov != "_unspecified" or cur[ok] == "_unspecified":
> +                cur[ok] = ov
> +        elif ov is not None or cur.get(ok, None) is None:
> +            cur[ok] = ov
> +
> +# check that every option has a description
> +# TODO: nixos-rebuild with flakes may hide the warning, maybe turn on -L by default for those?

Propagating the warnings to evaluation would be IFD. Let's keep it simple and turn it into an error.

Also doing it in activation is far from ideal, because now these originally static checks have to run at deployment time, or in case of dry activation, not deployment time but far too late into the process and on the wrong machine (considering remote activation such as NixOps, [runNixOS](https://docs.hercules-ci.com/hercules-ci-effects/reference/nix-functions/runnixos/), etc)
