From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos test ref/05 class ify test driver
Date: Tue, 05 Oct 2021 19:37:09 +0000
Message-ID: <126713.rc722593401@nixpkgs.nixlore.dev>
In-Reply-To: <126713.rc716416036@nixpkgs.nixlore.dev>
References: <126713@nixpkgs.nixlore.dev> <126713.rc716416036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126713#discussion_r722593401
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -908,41 +1016,225 @@ def unblock(self) -> None:
> [...]
> +        # TODO: don't side-effect environment here
> +        os.environ[f"QEMU_VDE_SOCKET_{self.nr}"] = str(self.socket_dir)
> 
> -def join_all() -> None:
> -    with log.nested("waiting for all VMs to finish"):
> -        for machine in machines:
> -            machine.wait_for_shutdown()
> +    def start(self) -> None:

Your commit has been cherrypicked into this branch.
