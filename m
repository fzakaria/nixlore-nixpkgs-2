From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/sgtpuzzles: init
Date: Sun, 18 Dec 2022 10:13:09 +0000
Message-ID: <202995.rc1051568854@nixpkgs.nixlore.dev>
In-Reply-To: <202995.patch.f86e1e9a7914@nixpkgs.nixlore.dev>
References: <202995@nixpkgs.nixlore.dev> <202995.patch.f86e1e9a7914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202995#discussion_r1051568854
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sgtpuzzles.nix b/nixos/tests/sgtpuzzles.nix
> @@ -0,0 +1,35 @@
> [...]
> +  testScript = { nodes, ... }:
> +  ''
> +    start_all()
> +    machine.wait_for_x()
> +
> +    machine.execute("mines >&2 &")
> +
> +    machine.wait_for_text("Mines")

Use wait_for_window
