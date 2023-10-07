From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mailman: store lock files in ephemeral directory in /run
Date: Sat, 07 Oct 2023 08:12:17 +0000
Message-ID: <259375.rc1349484861@nixpkgs.nixlore.dev>
In-Reply-To: <259375.rc1349474917@nixpkgs.nixlore.dev>
References: <259375@nixpkgs.nixlore.dev> <259375.rc1349474917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259375#discussion_r1349484861
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mailman.nix b/nixos/tests/mailman.nix
> @@ -63,5 +63,11 @@ import ./make-test-python.nix {
>          wait_for_api()
>          machine.succeed("curl --fail-with-body -sLSu restadmin:secretpassword http://localhost:8001/3.1/domains")
>          machine.succeed("curl --fail-with-body -sILS http://localhost/")
> +
> +    with subtest("service locking"):
> +        machine.fail("su -s /bin/sh -c 'mailman start' mailman")
> +        machine.execute("systemctl kill --signal=SIGKILL mailman")

Thought so, thanks! That makes a lot of sense and gives us robustness in both crashes and reboots. Nice.
