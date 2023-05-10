From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: use a unique tmpdir for VDE sockets
Date: Wed, 10 May 2023 14:06:58 +0000
Message-ID: <231032.rc1189967756@nixpkgs.nixlore.dev>
In-Reply-To: <231032.rc1189543655@nixpkgs.nixlore.dev>
References: <231032@nixpkgs.nixlore.dev> <231032.rc1189543655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231032#discussion_r1189967756
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/vlan.py b/nixos/lib/test-driver/test_driver/vlan.py
> @@ -24,7 +26,10 @@ def __repr__(self) -> str:
>  
>      def __init__(self, nr: int, tmp_dir: Path):
>          self.nr = nr
> -        self.socket_dir = tmp_dir / f"vde{self.nr}.ctl"
> +        self.socket_tmp = tempfile.TemporaryDirectory(
> +            prefix=f"vde{self.nr}.ctl", dir=tmp_dir
> +        )
> +        self.socket_dir = Path(self.socket_tmp.name)

I understand where you're coming from.

The whole architecture is mostly inherited from the old implementation in Perl. From what it does, the function/dir could also be called "state dir" (which it is actually called in other parts of the code) because it's function is to collect in one folder structure what piles up during a test (socket files, host-guest shared dir, screenshots, ...).
This is controlled via the `TMPDIR` environment variable, which also bash scripts from within modules/virtualisation/qemu-vm.nix expect (i guess that predates even the integration test driver).
Also, this variable is documented in the test driver documentation. People will expect the driver to work in a way that they can set this variable and then all the test state shows up in there.
So we cannot just randomize it here.

From a UX perspective, it is very convenient (and i would argue that most people would expect it like this) that the test state shows up right in front of you.
If you're running multiple tests from the same folder outside the sandbox, i would still argue that you can give each invocation different TMPDIR env vars on their way.
