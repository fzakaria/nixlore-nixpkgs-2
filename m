From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: use a unique tmpdir for VDE sockets
Date: Wed, 10 May 2023 08:51:50 +0000
Message-ID: <231032.rc1189570174@nixpkgs.nixlore.dev>
In-Reply-To: <231032.rc1189543655@nixpkgs.nixlore.dev>
References: <231032@nixpkgs.nixlore.dev> <231032.rc1189543655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231032#discussion_r1189570174
X-GitHub-Login: delroth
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

Let me rephrase: get_tmp_dir in driver.py right now doesn't make sense to me.

tempfile.gettempdir() is documented by Python to only return a *directory* that is *user writable*. If it can't find one, it returns cwd.

get_tmp_dir calls tempfile.gettempdir(), tries to mkdir the result, then checks that the result is a directory and that it's user writable. That's redundant with what tempfile.gettempdir() does.

Have I missed something that makes get_tmp_dir useful, or is ripping it out while refactoring fine?
