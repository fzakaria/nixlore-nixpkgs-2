From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/test-driver: run callbacks during Machine.wait_for_console_text
Date: Thu, 20 Jan 2022 08:55:44 +0000
Message-ID: <155730.rc788529023@nixpkgs.nixlore.dev>
In-Reply-To: <155730.patch.39e3d48b023a@nixpkgs.nixlore.dev>
References: <155730@nixpkgs.nixlore.dev> <155730.patch.39e3d48b023a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155730#discussion_r788529023
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/driver.py b/nixos/lib/test-driver/test_driver/driver.py
> @@ -10,6 +11,20 @@
> [...]
> +) -> Iterator[None]:
> +    with rootlog.nested(f"Waiting for exception {regex!r}"):
> +        try:
> +            yield
> +        except exception as e:  # type: ignore
> +            if re.search(regex, str(e)):
> +                return
> +        raise Exception(f"Excpected exception {regex!r}")

Typo.
