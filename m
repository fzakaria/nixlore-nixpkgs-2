From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: fix allow_reboot
Date: Thu, 16 Mar 2023 16:42:23 +0000
Message-ID: <221251.rc1139034622@nixpkgs.nixlore.dev>
In-Reply-To: <221251.rc1138197930@nixpkgs.nixlore.dev>
References: <221251@nixpkgs.nixlore.dev> <221251.rc1138197930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221251#discussion_r1139034622
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
> @@ -946,6 +943,15 @@ def crash(self) -> None:
>          self.send_monitor_command("quit")
>          self.wait_for_shutdown()
>  
> +    def reboot(self) -> None:
> +        """Press Ctrl+Alt+Delete in the guest.
> +
> +        Prepares the machine to be reconnected which is useful if the
> +        machine was started with `allow_reboot = True`

Ok, i just played around with it. We get a broken pipe exception in the `start()` method. That should be good enough for the beginning.
