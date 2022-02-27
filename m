From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switch-to-configuration: Document and test handling of socket-activated services
Date: Sun, 27 Feb 2022 20:32:55 +0000
Message-ID: <161838.rc815488336@nixpkgs.nixlore.dev>
In-Reply-To: <161838.patch.f6ad15fd8c6d@nixpkgs.nixlore.dev>
References: <161838@nixpkgs.nixlore.dev> <161838.patch.f6ad15fd8c6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161838#discussion_r815488336
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/switch-test.nix b/nixos/tests/switch-test.nix
> @@ -699,11 +811,11 @@ import ./make-test-python.nix ({ pkgs, ...} : {
>          assert_contains(out, "OnCalendar=2014-03-25 02:59:56 UTC")
>          out = switch_to_specialisation("${machine}", "timerModified")
>          assert_lacks(out, "stopping the following units:")
> +        assert_lacks(out, "NOT restarting the following units:")
>          assert_lacks(out, "reloading the following units:")
> -        assert_contains(out, "restarting the following units: test-timer.timer\n")
> +        assert_contains(out, "\nrestarting the following units: test-timer.timer\n")

why aren't we stripping away the spaces from each `out` variable (or rather in the `switch_to_specialisation` function)? is it important to check the newline everywhere?
