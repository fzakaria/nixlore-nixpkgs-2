From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/*: split docs build
Date: Sat, 18 Dec 2021 17:25:00 +0000
Message-ID: <149532.rc771846456@nixpkgs.nixlore.dev>
In-Reply-To: <149532.rc771844289@nixpkgs.nixlore.dev>
References: <149532@nixpkgs.nixlore.dev> <149532.rc771844289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149532#discussion_r771846456
X-GitHub-Login: pennae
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

we could redirect them to another file in the `options.json` out path, but that then has to be propagated at least five steps deep to make it to activation. would prefer to turn the warnings into errors unless the user explicitly turns them off to be honest.
