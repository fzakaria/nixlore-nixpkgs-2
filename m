From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/test-driver: add Machine.record_audio
Date: Mon, 31 Jan 2022 10:54:33 +0000
Message-ID: <153916.rc795554290@nixpkgs.nixlore.dev>
In-Reply-To: <153916.patch.3b6bd665857a@nixpkgs.nixlore.dev>
References: <153916@nixpkgs.nixlore.dev> <153916.patch.3b6bd665857a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153916#discussion_r795554290
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
> @@ -720,6 +727,77 @@ def screenshot(self, filename: str) -> None:
> [...]
> +        filename: str,
> +        allow_silence: bool = False,
> +        device: str = "audio_device",
> +        sample_rate: int = 44100,
> +        bit_depth: int = 16,
> +        channels: int = 2,
> +    ) -> Iterator[None]:
> +        filename = add_extension_if_simple_name(filename, "wav")

what do you think about simply enforcing that the user provided a sane filename and throwing a nice self-explaining exception otherwise?
