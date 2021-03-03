From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postrunner: init at 1.0.5
Date: Wed, 03 Mar 2021 22:21:51 +0000
Message-ID: <113317.rc586836666@nixpkgs.nixlore.dev>
In-Reply-To: <113317@nixpkgs.nixlore.dev>
References: <113317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113317#discussion_r586836666
X-GitHub-Login: nicknovitski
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

A "test" like this can be implemented as an [installCheck](https://nixos.org/manual/nixpkgs/stable/#ssec-installCheck-phase).
