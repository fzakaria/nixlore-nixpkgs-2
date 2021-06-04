From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-vm/tests: Refactor nixos-vm tests
Date: Fri, 04 Jun 2021 23:44:49 +0000
Message-ID: <125418.rc645906597@nixpkgs.nixlore.dev>
In-Reply-To: <125418.rc644558526@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev> <125418.rc644558526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418#discussion_r645906597
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/lib/driver.py b/nixos/lib/test-driver/lib/driver.py
> @@ -0,0 +1,256 @@
> [...]
> +        common.eprint(message, attributes)
> +        self._drain_log_queue()
> +        self._log_line(message, attributes)
> +
> +    def log_serial(self, message: str, attributes: Dict[str, str] = {}) -> None:
> +        self._enqueue((message, {"type": "serial"}))
> +        if self.enable_serial_logs:
> +            common.print(Style.DIM + message + Style.RESET_ALL)

Can we bounce ideas in https://matrix.to/#/#nixpkgs-pr-125372:matrix.org ? Resolving in the meantime, since I don't plan to work on this until further input / brainstorming.
