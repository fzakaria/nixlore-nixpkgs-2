From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs: improve error messages for multi-title manual chapters
Date: Thu, 02 Feb 2023 22:22:58 +0000
Message-ID: <214263.rc1095152503@nixpkgs.nixlore.dev>
In-Reply-To: <214263.rc1095144114@nixpkgs.nixlore.dev>
References: <214263@nixpkgs.nixlore.dev> <214263.rc1095144114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214263#discussion_r1095152503
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/__init__.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/__init__.py
> @@ -1,12 +1,41 @@
> [...]
> +                print("", file=sys.stderr, end=sep)
> +                sep = "\n"
> +                buf = StringIO()
> +                pprint(arg, stream=buf)
> +                for l in buf.getvalue().splitlines():
> +                    print("\t", l, file=sys.stderr, sep="")
> +    else:
> +        print(e)

`match` isn't in python 3.9, which we should probably try to support as long as nixpkgs carries it. but if that turns out not as important this does look better!
