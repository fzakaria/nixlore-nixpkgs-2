From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: add optional address arg to wait_for_{open,closed}_port
Date: Thu, 29 Dec 2022 14:32:57 +0000
Message-ID: <208225.rc1058985792@nixpkgs.nixlore.dev>
In-Reply-To: <208225.rc1058982418@nixpkgs.nixlore.dev>
References: <208225@nixpkgs.nixlore.dev> <208225.rc1058982418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208225#discussion_r1058985792
X-GitHub-Login: bjornfor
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

I can do that in a follow-up PR. (I feel it's out of scope for the current topic.)
