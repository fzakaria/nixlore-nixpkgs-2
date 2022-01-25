From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] [WIP]: nixosTests.nixos-test-driver
Date: Tue, 25 Jan 2022 11:03:33 +0000
Message-ID: <154168.rc791599517@nixpkgs.nixlore.dev>
In-Reply-To: <154168.patch.be1c47056905@nixpkgs.nixlore.dev>
References: <154168@nixpkgs.nixlore.dev> <154168.patch.be1c47056905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154168#discussion_r791599517
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
> @@ -410,8 +375,8 @@ def wait_for_monitor_prompt(self) -> str:
>  
>      def send_monitor_command(self, command: str) -> str:
>          self.run_callbacks()
> -        with self.nested("sending monitor command: {}".format(command)):
> -            message = ("{}\n".format(command)).encode()
> +        with self.nested(f"sending monitor command: {command}"):
> +            message = f"{command}\n".encode()

why refactor format now?
