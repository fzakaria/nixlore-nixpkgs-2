From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/osk-sdl: init
Date: Sun, 06 Nov 2022 04:42:51 +0000
Message-ID: <184833.rc1014768384@nixpkgs.nixlore.dev>
In-Reply-To: <184833.patch.31e5449d2a17@nixpkgs.nixlore.dev>
References: <184833@nixpkgs.nixlore.dev> <184833.patch.31e5449d2a17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184833#discussion_r1014768384
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-initrd-luks-osk-sdl.nix b/nixos/tests/systemd-initrd-luks-osk-sdl.nix
> @@ -0,0 +1,66 @@
> [...]
> +    # Boot and decrypt the disk
> +    machine.start()
> +    import time
> +    machine.wait_for_text("Enter disk decryption passphrase")
> +    machine.screenshot("prompt")
> +    for c in "${passphrase}":
> +        machine.send_chars(c)
> +        time.sleep(1)

Perhaps I should cherry-pick https://github.com/NixOS/nixpkgs/pull/173108/commits/1f80bec5e915394d7f45d75e7d676f57e18119fb instead.
