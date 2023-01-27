From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/sgtpuzzles: init
Date: Fri, 27 Jan 2023 11:17:47 +0000
Message-ID: <202995.rc1088844210@nixpkgs.nixlore.dev>
In-Reply-To: <202995.rc1087887127@nixpkgs.nixlore.dev>
References: <202995@nixpkgs.nixlore.dev> <202995.rc1087887127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202995#discussion_r1088844210
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sgtpuzzles.nix b/nixos/tests/sgtpuzzles.nix
> @@ -0,0 +1,35 @@
> [...]
> +    start_all()
> +    machine.wait_for_x()
> +
> +    machine.execute("mines >&2 &")
> +
> +    machine.wait_for_window("Mines")
> +    machine.wait_for_text("Game Type Help")
> +    machine.wait_for_text("Marked")

TIL `wait_for_text` accepts a regex. However, when I tried this, the wait_for_text didn't recognize the text. I guess `wait_for_text` doesn't work across what Tesseract considers to be a newline?

Note that "Game Type Help" and "Marked" appear on separate lines of https://user-images.githubusercontent.com/61303/204078817-e21b659f-6e33-4f09-ba56-73e9dcd413c5.png

As a sanity test, `r"Game.*Help"` did work, as expected.
