From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] [WIP]: nixosTests.nixos-test-driver
Date: Tue, 25 Jan 2022 12:26:43 +0000
Message-ID: <154168.rc791660707@nixpkgs.nixlore.dev>
In-Reply-To: <154168.rc791588100@nixpkgs.nixlore.dev>
References: <154168@nixpkgs.nixlore.dev> <154168.rc791588100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154168#discussion_r791660707
X-GitHub-Login: Synthetica9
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

They were only used internally, didn't use anything in the Logger instance, and didn't have close enough relation to the Logger class (imo) to justify being `@staticmethod`
