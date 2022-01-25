From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/test-driver: use an argument instead of the out env-var
Date: Tue, 25 Jan 2022 10:28:11 +0000
Message-ID: <153854.rc791570075@nixpkgs.nixlore.dev>
In-Reply-To: <153854.rc791025695@nixpkgs.nixlore.dev>
References: <153854@nixpkgs.nixlore.dev> <153854.rc791025695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153854#discussion_r791570075
X-GitHub-Login: marijanp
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

I did that, but I needed to redefine itsince it should not raise a argparse specific exception
