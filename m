From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixosTests.nixos-test-driver: init
Date: Thu, 10 Feb 2022 11:42:24 +0000
Message-ID: <157161.rc803588020@nixpkgs.nixlore.dev>
In-Reply-To: <157161.rc800151208@nixpkgs.nixlore.dev>
References: <157161@nixpkgs.nixlore.dev> <157161.rc800151208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157161#discussion_r803588020
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
> @@ -804,23 +807,26 @@ def screen_matches(last: bool) -> bool:
> [...]
> -                    self.sleep(1)
> -                    continue
> -                console.seek(0)
> -                matches = re.search(regex, console.read())
> -                if matches is not None:
> -                    return
> +                    return False
> +                # TODO: call run_callbacks() here

Yeah, currently waiting for console text that never shows up breaks the cooperative multitasking model we use for `polling_condition`. Not for this PR tho.
