From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixosTests.nixos-test-driver: init
Date: Sun, 06 Feb 2022 09:43:27 +0000
Message-ID: <157161.rc800153854@nixpkgs.nixlore.dev>
In-Reply-To: <157161.patch.773ef3690c2e@nixpkgs.nixlore.dev>
References: <157161@nixpkgs.nixlore.dev> <157161.patch.773ef3690c2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157161#discussion_r800153854
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/tty.py b/nixos/tests/nixos-test-driver/tty.py
> @@ -0,0 +1,26 @@
> [...]
> +    machine.wait_until_tty_matches(1, re.escape(test_string), timeout=10)
> +    machine.send_key("ctrl-d")
> +
> +with subtest("wait_for_console_text"):
> +    with subtest("failure"), no_sleep(), must_raise("action timed out"):
> +        machine.wait_for_console_text("foobar", timeout=10)
> +
> +#     with subtest("success"):

Why is this commented out?
