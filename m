From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-runner: Fix execute() flakiness
Date: Mon, 25 Oct 2021 09:29:47 +0000
Message-ID: <142747.rc735420921@nixpkgs.nixlore.dev>
In-Reply-To: <142747.patch.1640359f333d@nixpkgs.nixlore.dev>
References: <142747@nixpkgs.nixlore.dev> <142747.patch.1640359f333d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142747#discussion_r735420921
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -582,24 +582,35 @@ def require_unit_state(self, unit: str, require_state: str = "active") -> None:
> [...]
> +        while True:
> +            # This receives up to 4096 bytes from the socket
> +            chunk = self.shell.recv(4096)
> +
> +            decoded = chunk.decode()
> +            print(f"c={decoded}")
> +            output_buffer += [decoded]
> +            if decoded[-1] == "\n":

Is this guaranteed to be the last character? What happens if we receive two lines in one `recv` call?
