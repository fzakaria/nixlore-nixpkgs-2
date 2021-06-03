From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-vm/tests: Refactor nixos-vm tests
Date: Thu, 03 Jun 2021 07:37:04 +0000
Message-ID: <125418.rc644558526@nixpkgs.nixlore.dev>
In-Reply-To: <125418.patch.75750bc905bd@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev> <125418.patch.75750bc905bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418#discussion_r644558526
X-GitHub-Login: tfc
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

not sure if the XML logger should have to do anything with printing.

it would be very nice to be able to remove anything that has to do with printing from this class, and then have a `CompositeLogger` class that contains a normal logger and an xml logger and simply forwards calls to both. not sure how to handle the nesting for those classes but i bet there are possibilities.
