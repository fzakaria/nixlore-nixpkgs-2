From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOps test
Date: Mon, 18 Oct 2021 10:08:51 +0000
Message-ID: <142035.rc730770221@nixpkgs.nixlore.dev>
In-Reply-To: <142035.rc730618900@nixpkgs.nixlore.dev>
References: <142035@nixpkgs.nixlore.dev> <142035.rc730618900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142035#discussion_r730770221
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixops/default.nix b/nixos/tests/nixops/default.nix
> @@ -0,0 +1,108 @@
> [...]
> +
> +        # while loop:
> +        # Put newlines on console, to flush the console reader's line buffer
> +        # in case nixops' last output did not end in a newline, as is the case
> +        # with a status line (if implemented?)
> +        deployer.succeed("while sleep 60; do echo [60s passed] >/dev/console; done & sudo -iu person sh -c 'cd ~/unicorn; nixops deploy --confirm 1>&2'")
> +
> +        deployer.succeed("""sudo -iu person sh -c 'cd ~/unicorn; nixops ssh server "hello | figlet"'""")

Thank you, it's much nicer now!
