From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: use a unique tmpdir for VDE sockets
Date: Wed, 10 May 2023 08:43:19 +0000
Message-ID: <231032.rc1189559066@nixpkgs.nixlore.dev>
In-Reply-To: <231032.rc1189543655@nixpkgs.nixlore.dev>
References: <231032@nixpkgs.nixlore.dev> <231032.rc1189543655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231032#discussion_r1189559066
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

(I'm mostly wondering if you know of a common situation where that logic of `mkdir $TMPDIR` is actually useful -- it shouldn't be exercised in the Nix sandbox where /build is already there, and I can't imagine it happens on non-broken systems?)
