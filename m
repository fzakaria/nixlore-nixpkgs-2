From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Mon, 25 Sep 2023 22:27:57 +0000
Message-ID: <254813.rc1336443253@nixpkgs.nixlore.dev>
In-Reply-To: <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev> <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#discussion_r1336443253
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rosenpass.nix b/nixos/tests/rosenpass.nix
> @@ -0,0 +1,161 @@
> [...]
> +    # Path in `/etc` where keys will be placed.
> +    etc = "/etc/rosenpass"
> +
> +    start_all()
> +
> +    # Gently stop Rosenpass to avoid crashes during key generation/distribution.
> +    for machine in [server, client]:
> +        machine.execute("systemctl stop rosenpass.service")

You may want to `wait_for_unit("multi-user.target")` first to ensure the VMs have fully started up.
