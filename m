From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/test-driver: run callbacks during Machine.wait_for_console_text
Date: Thu, 20 Jan 2022 09:42:12 +0000
Message-ID: <155730.rc788577373@nixpkgs.nixlore.dev>
In-Reply-To: <155730.rc788530244@nixpkgs.nixlore.dev>
References: <155730@nixpkgs.nixlore.dev> <155730.rc788530244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155730#discussion_r788577373
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
> @@ -805,21 +805,22 @@ def screen_matches(last: bool) -> bool:
> [...]
>          with self.nested("waiting for {} to appear on console".format(regex)):
>              # Buffer the console output, this is needed
>              # to match multiline regexes.
>              console = io.StringIO()
>              while True:
>                  try:
> -                    console.write(self.last_lines.get())
> +                    console.write(self.last_lines.get(timeout=1))

(I'm not sure how you imagine this to fail, but I personally don't see it)
