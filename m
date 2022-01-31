From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/test-driver: add Machine.record_audio
Date: Mon, 31 Jan 2022 10:55:44 +0000
Message-ID: <153916.rc795555250@nixpkgs.nixlore.dev>
In-Reply-To: <153916.patch.3b6bd665857a@nixpkgs.nixlore.dev>
References: <153916@nixpkgs.nixlore.dev> <153916.patch.3b6bd665857a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153916#discussion_r795555250
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
> @@ -720,6 +727,77 @@ def screenshot(self, filename: str) -> None:
> [...]
> +
> +        info_capture_regex = re.compile(
> +            r"^\[(\d+)\]: Capturing audio\(\d+,\d+,\d+\) to (.*): (\d+) bytes$",
> +        )
> +
> +        def capture_info() -> Optional[Tuple[int, int]]:
> +            output = self.send_monitor_command("info capture")
> +            lines = output.split("\r\n")

i suspect that `split()` does more what you want:

```python
>>> "\r\nbla\r\n\r\nblubb\r\n".split("\r\n")
['', 'bla', '', 'blubb', '']
>>> "\r\nbla\r\n\r\nblubb\r\n".split()
['bla', 'blubb']
```
