From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxd: enable support for experimental LXD UI
Date: Wed, 05 Jul 2023 12:53:33 +0000
Message-ID: <241314.rc1253065324@nixpkgs.nixlore.dev>
In-Reply-To: <241314.rc1253006497@nixpkgs.nixlore.dev>
References: <241314@nixpkgs.nixlore.dev> <241314.rc1253006497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241314#discussion_r1253065324
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/lxd-ui.nix b/nixos/tests/lxd-ui.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  testScript = ''
> +    machine.wait_for_unit("sockets.target")
> +    machine.wait_for_unit("lxd.service")
> +    machine.wait_for_file("/var/lib/lxd/unix.socket")
> +
> +    # It takes additional second for lxd to settle
> +    machine.sleep(1)

Changed this to use `lxd waitready`.
