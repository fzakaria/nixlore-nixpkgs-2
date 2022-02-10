From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixosTests.nixos-test-driver: init
Date: Thu, 10 Feb 2022 11:43:52 +0000
Message-ID: <157161.rc803589097@nixpkgs.nixlore.dev>
In-Reply-To: <157161.rc800153854@nixpkgs.nixlore.dev>
References: <157161@nixpkgs.nixlore.dev> <157161.rc800153854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157161#discussion_r803589097
X-GitHub-Login: Synthetica9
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

Because wait_for_console_text did something else than I initially thought, and I haven't found a good way to test it yet.
