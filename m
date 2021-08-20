From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos test ref/05 class ify test driver
Date: Fri, 20 Aug 2021 14:51:29 +0000
Message-ID: <126713.rc693008805@nixpkgs.nixlore.dev>
In-Reply-To: <126713.patch.5c666cdf6261@nixpkgs.nixlore.dev>
References: <126713@nixpkgs.nixlore.dev> <126713.patch.5c666cdf6261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126713#discussion_r693008805
X-GitHub-Login: blaggacao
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

@tfc do you have an idea if/how we can avoid to pipe that over the global environment / state?
