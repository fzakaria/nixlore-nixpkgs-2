From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/test-driver: add Machine.record_audio
Date: Mon, 31 Jan 2022 10:57:45 +0000
Message-ID: <153916.rc795556787@nixpkgs.nixlore.dev>
In-Reply-To: <153916.patch.3b6bd665857a@nixpkgs.nixlore.dev>
References: <153916@nixpkgs.nixlore.dev> <153916.patch.3b6bd665857a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153916#discussion_r795556787
X-GitHub-Login: tfc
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

reading this function feels like there is a lot of qemu-audio-capture specific domain logic and only a little bit of glue code that calls qemu-stuff and then throws it through the domain-specific code.

If you put the domain-specific part into a pure function, you would make it unit-testable and have test cases that at the same time document the interface that you expect from qemu. what do you think, does this make sense in your opinion, or do my ideas result in more work than value?
