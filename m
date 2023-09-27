From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/test-driver: use QMP API to watch for VM state
Date: Wed, 27 Sep 2023 10:31:27 +0000
Message-ID: <257535.rc1338404410@nixpkgs.nixlore.dev>
In-Reply-To: <257535.rc1338192565@nixpkgs.nixlore.dev>
References: <257535@nixpkgs.nixlore.dev> <257535.rc1338192565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257535#discussion_r1338404410
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
> @@ -1083,15 +1094,18 @@ def create_socket(path: Path) -> socket.socket:
>  
>          monitor_socket = create_socket(clear(self.monitor_path))
>          shell_socket = create_socket(clear(self.shell_path))
> +        self.qmp_client = QMPClient(self.name)

Right, that makes sense
