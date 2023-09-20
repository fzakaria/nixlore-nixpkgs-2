From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Systemd stage 1 testing backdoor
Date: Wed, 20 Sep 2023 08:31:09 +0000
Message-ID: <256226.rc1331241071@nixpkgs.nixlore.dev>
In-Reply-To: <256226.rc1331011273@nixpkgs.nixlore.dev>
References: <256226@nixpkgs.nixlore.dev> <256226.rc1331011273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256226#discussion_r1331241071
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
> @@ -1236,3 +1236,14 @@ def release(self) -> None:
>      def run_callbacks(self) -> None:
>          for callback in self.callbacks:
>              callback()
> +
> +    def switch_root(self) -> None:

The code looks overly specific. If there is just this one test that needs it, i'd rather have this code in the test as a helper function.

We already have other code that does `self.connected = false`, so this part can be considered as already part of the outer interface.
