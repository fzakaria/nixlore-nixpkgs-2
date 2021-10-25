From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-runner: Fix execute() flakiness
Date: Mon, 25 Oct 2021 09:35:57 +0000
Message-ID: <142747.rc735425947@nixpkgs.nixlore.dev>
In-Reply-To: <142747.rc735420921@nixpkgs.nixlore.dev>
References: <142747@nixpkgs.nixlore.dev> <142747.rc735420921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142747#discussion_r735425947
X-GitHub-Login: dasJ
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

Then this breaks. But I don't see how we would receive two lines when we base64-encode the output and tell base64 to not add \n after 76 characters
