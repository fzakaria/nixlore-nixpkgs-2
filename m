From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-runner: Fix execute() flakiness
Date: Mon, 25 Oct 2021 10:11:02 +0000
Message-ID: <142747.rc735453728@nixpkgs.nixlore.dev>
In-Reply-To: <142747.rc735420921@nixpkgs.nixlore.dev>
References: <142747@nixpkgs.nixlore.dev> <142747.rc735420921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142747#discussion_r735453728
X-GitHub-Login: roberth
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

Also, the exit code is won't be printed before this method returns, so lgtm.
