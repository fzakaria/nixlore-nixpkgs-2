From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postrunner: init at 1.0.5
Date: Thu, 24 Jun 2021 19:20:32 +0000
Message-ID: <113317.rc658221222@nixpkgs.nixlore.dev>
In-Reply-To: <113317.rc586836666@nixpkgs.nixlore.dev>
References: <113317@nixpkgs.nixlore.dev> <113317.rc586836666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113317#discussion_r658221222
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postrunner.nix b/nixos/tests/postrunner.nix
> @@ -0,0 +1,38 @@
> [...]
> +        machine.send_chars("foobar\n")
> +        machine.wait_until_succeeds("pgrep -u alice bash")
> +        machine.screenshot("0_alice_logged_in")
> +
> +    with subtest("Use postrunner"):
> +        machine.succeed("echo ${pkgs.postrunner.meta.version}")
> +        machine.screenshot("1_should_be_postrunner_version")
> +        machine.succeed("postrunner --version")

Alternately, you can use `passthru.tests` with `runCommand` helper, see https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests
