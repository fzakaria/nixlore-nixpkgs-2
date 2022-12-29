From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: add optional address arg to wait_for_{open,closed}_port
Date: Thu, 29 Dec 2022 14:26:07 +0000
Message-ID: <208225.rc1058982418@nixpkgs.nixlore.dev>
In-Reply-To: <208225.patch.dba49a43a08e@nixpkgs.nixlore.dev>
References: <208225@nixpkgs.nixlore.dev> <208225.patch.dba49a43a08e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208225#discussion_r1058982418
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
> @@ -699,20 +699,22 @@ def check_file(_: Any) -> bool:
> [...]
> +    def wait_for_open_port(self, port: int, addr: str = "localhost") -> None:
>          def port_is_open(_: Any) -> bool:
> -            status, _ = self.execute("nc -z localhost {}".format(port))
> +            status, _ = self.execute("nc -z {} {}".format(addr, port))
>              return status == 0
>  
> -        with self.nested("waiting for TCP port {}".format(port)):
> +        with self.nested("waiting for TCP port {} on {}".format(port, addr)):

The PR looks great overall.

While you are touching these strings, can you please also switch them over to the interpolated format `f"some string with a {var}"` for improved readability?
