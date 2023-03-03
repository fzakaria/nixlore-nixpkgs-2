From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/sgtpuzzles: init
Date: Fri, 03 Mar 2023 13:55:19 +0000
Message-ID: <202995.rc1124487169@nixpkgs.nixlore.dev>
In-Reply-To: <202995.rc1087887127@nixpkgs.nixlore.dev>
References: <202995@nixpkgs.nixlore.dev> <202995.rc1087887127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202995#discussion_r1124487169
X-GitHub-Login: tomfitzhenry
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

Worked around by removing one of the wait_for_text calls. It was superfluous.
