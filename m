From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos test ref/05 class ify test driver
Date: Mon, 27 Sep 2021 07:09:46 +0000
Message-ID: <126713.rc716414957@nixpkgs.nixlore.dev>
In-Reply-To: <126713.rc693008805@nixpkgs.nixlore.dev>
References: <126713@nixpkgs.nixlore.dev> <126713.rc693008805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126713#discussion_r716414957
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -908,47 +1011,223 @@ def unblock(self) -> None:
> [...]
> 
> -def join_all() -> None:
> -    global machines
> -    with log.nested("waiting for all VMs to finish"):
> -        for machine in machines:
> -            machine.wait_for_shutdown()
> +        # TODO: don't side-effect environment here
> +        os.environ[f"QEMU_VDE_SOCKET_{self.nr}"] = str(self.socket_dir)

with the current design of the vm scripts, unfortunately not. but our restauration PRs have a history of being very overloaded and so i would really like to scope that out.
