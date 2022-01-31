From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/test-driver: add Machine.record_audio
Date: Mon, 31 Jan 2022 13:29:47 +0000
Message-ID: <153916.rc795669698@nixpkgs.nixlore.dev>
In-Reply-To: <153916.rc795556787@nixpkgs.nixlore.dev>
References: <153916@nixpkgs.nixlore.dev> <153916.rc795556787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153916#discussion_r795669698
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
> @@ -720,6 +727,77 @@ def screenshot(self, filename: str) -> None:
> [...]
> +        filename = add_extension_if_simple_name(filename, "wav")
> +        out_path = self.out_dir / filename
> +
> +        info_capture_regex = re.compile(
> +            r"^\[(\d+)\]: Capturing audio\(\d+,\d+,\d+\) to (.*): (\d+) bytes$",
> +        )
> +
> +        def capture_info() -> Optional[Tuple[int, int]]:

I feel like it is already pretty testable by calling it in weird conditions (capture already running at the same filename, invalid arguments, "manually" stopping the capture, etc.)
