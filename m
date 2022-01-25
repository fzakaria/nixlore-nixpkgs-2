From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] [WIP]: nixosTests.nixos-test-driver
Date: Tue, 25 Jan 2022 10:49:36 +0000
Message-ID: <154168.rc791588100@nixpkgs.nixlore.dev>
In-Reply-To: <154168.patch.e60a78c7de32@nixpkgs.nixlore.dev>
References: <154168@nixpkgs.nixlore.dev> <154168.patch.e60a78c7de32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154168#discussion_r791588100
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/logger.py b/nixos/lib/test-driver/test_driver/logger.py
> @@ -10,6 +10,20 @@
> [...]
> +        return "{}: {}".format(attributes["machine"], message)
> +    return message
> +
> +
> +def _eprint(*args: object, **kwargs: Any) -> None:
> +    print(*args, file=sys.stderr, **kwargs)
> +
> +

What is the reason for factoring these functions out?
