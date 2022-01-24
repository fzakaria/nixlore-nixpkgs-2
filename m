From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/test-driver: use an argument instead of the out env-var
Date: Mon, 24 Jan 2022 18:10:49 +0000
Message-ID: <153854.rc791025695@nixpkgs.nixlore.dev>
In-Reply-To: <153854.patch.e17fcbc96630@nixpkgs.nixlore.dev>
References: <153854@nixpkgs.nixlore.dev> <153854.patch.e17fcbc96630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153854#discussion_r791025695
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/__init__.py b/nixos/lib/test-driver/test_driver/__init__.py
> @@ -33,6 +33,18 @@ def __call__(self, parser, namespace, values, option_string=None):  # type: igno
> [...]
> +        if not values.is_dir():
> +            raise argparse.ArgumentTypeError("{0} is not a directory".format(values))
> +        if os.access(values, os.W_OK):
> +            setattr(namespace, self.dest, values)
> +        else:
> +            raise argparse.ArgumentTypeError(
> +                "{0} is not a writeable directory".format(values)
> +            )

If we're gonna introduce this mechanism, can we also use it for `$TEMPDIR`?
