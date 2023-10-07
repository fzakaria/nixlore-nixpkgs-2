From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mailman: store lock files in ephemeral directory in /run
Date: Sat, 07 Oct 2023 06:49:54 +0000
Message-ID: <259375.rc1349474917@nixpkgs.nixlore.dev>
In-Reply-To: <259375.patch.dfed4da1db55@nixpkgs.nixlore.dev>
References: <259375@nixpkgs.nixlore.dev> <259375.patch.dfed4da1db55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259375#discussion_r1349474917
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

Interesting. Just for clarification: the systemd management means that the unit failure (and cgroup cleanup) causes a cleanup of the run directory, too? I was a bit surprised when reading this test as I was expecting we'd have to actually crash the machine ...
