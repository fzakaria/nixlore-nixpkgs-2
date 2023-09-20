From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Systemd stage 1 testing backdoor
Date: Wed, 20 Sep 2023 08:38:23 +0000
Message-ID: <256226.rc1331250924@nixpkgs.nixlore.dev>
In-Reply-To: <256226.rc1331011273@nixpkgs.nixlore.dev>
References: <256226@nixpkgs.nixlore.dev> <256226.rc1331011273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256226#discussion_r1331250924
X-GitHub-Login: ElvishJerricco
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

@tfc This is going to be a generically useful feature. We have a lot of systemd-initrd tests and *several* of them would be better off using this instead of some of the weird tricks they're using currently. The systemd-initrd-simple test isn't even benefiting from it; just testing that it works right.
