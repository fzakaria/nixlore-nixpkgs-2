From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: use pythons logging module
Date: Sun, 30 Aug 2020 21:55:09 +0000
Message-ID: <96254.rc479820645@nixpkgs.nixlore.dev>
In-Reply-To: <96254.patch.87214dbd10be@nixpkgs.nixlore.dev>
References: <96254@nixpkgs.nixlore.dev> <96254.patch.87214dbd10be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96254#discussion_r479820645
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> @@ -292,14 +228,6 @@ def create_startcommand(args: Dict[str, str]) -> str:
> [...]
>  
> -    def log(self, msg: str) -> None:
> -        self.logger.log(msg, {"machine": self.name})
> -
> -    def nested(self, msg: str, attrs: Dict[str, str] = {}) -> _GeneratorContextManager:
> -        my_attrs = {"machine": self.name}
> -        my_attrs.update(attrs)
> -        return self.logger.nested(msg, my_attrs)

Removing `Machine.nested` has broken a number of tests that used it, including the channel-blocking chromium test:

```console
$ git grep '\.nested' nixos/tests
nixos/tests/chromium.nix:        with machine.nested("Creating a new Chromium window"):
nixos/tests/chromium.nix:        with machine.nested("Waiting for new Chromium window to appear"):
nixos/tests/chromium.nix:        with machine.nested(description):
nixos/tests/dhparams.nix:      with machine.nested("switch to generation ${toString gen}"):
nixos/tests/dhparams.nix:        with machine.nested(f"check bit size of {path}"):
nixos/tests/initrd-network-ssh/default.nix:    with client.nested("waiting for SSH server to come up"):
nixos/tests/taskserver.nix:            with client.nested(f"initialize client for user {user}"):
nixos/tests/taskserver.nix:                with client.nested("importing taskwarrior configuration"):
nixos/tests/taskserver.nix:        with server.nested("(re-)add imperative user bar"):
nixos/tests/virtualbox.nix:      with machine.nested("Checking for privilege escalation"):
nixos/tests/virtualbox.nix:    with machine.nested("Checking for privilege escalation"):
```

#96699
