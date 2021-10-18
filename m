From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOps test
Date: Mon, 18 Oct 2021 06:57:47 +0000
Message-ID: <142035.rc730618900@nixpkgs.nixlore.dev>
In-Reply-To: <142035.patch.c64881b6da47@nixpkgs.nixlore.dev>
References: <142035@nixpkgs.nixlore.dev> <142035.patch.c64881b6da47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142035#discussion_r730618900
X-GitHub-Login: tfc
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

the `sudo -iu person sh -c '{some commands}'` pattern is used here multiple times. outsourcing them into a little function that uses `shlex.quote` would also be helpful in the sense that you would have less work quoting stuff, which would also be less noisy for the reader.
