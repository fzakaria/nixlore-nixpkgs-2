From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/sgtpuzzles: init
Date: Thu, 26 Jan 2023 13:57:23 +0000
Message-ID: <202995.rc1087887127@nixpkgs.nixlore.dev>
In-Reply-To: <202995.patch.f86e1e9a7914@nixpkgs.nixlore.dev>
References: <202995@nixpkgs.nixlore.dev> <202995.patch.f86e1e9a7914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202995#discussion_r1087887127
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sgtpuzzles.nix b/nixos/tests/sgtpuzzles.nix
> @@ -0,0 +1,35 @@
> [...]
> +    start_all()
> +    machine.wait_for_x()
> +
> +    machine.execute("mines >&2 &")
> +
> +    machine.wait_for_window("Mines")
> +    machine.wait_for_text("Game Type Help")
> +    machine.wait_for_text("Marked")

We can avoid doing OCR two times by using a single wait_for_text call. `r"Game Type Help.*Marked"` should work
