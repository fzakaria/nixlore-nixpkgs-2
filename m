From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/*: split docs build
Date: Sat, 18 Dec 2021 16:58:06 +0000
Message-ID: <149532.rc771844289@nixpkgs.nixlore.dev>
In-Reply-To: <149532.patch.50954ad1c584@nixpkgs.nixlore.dev>
References: <149532@nixpkgs.nixlore.dev> <149532.patch.50954ad1c584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149532#discussion_r771844289
X-GitHub-Login: cole-h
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

May be a dumb idea, but would it be possible to write all these warnings out to a file and have some later step consume that file to output warnings in a way that flakes won't hide?

Or, maybe write it out to a file and change the activation / switch-to-configuration script to read that file?
