From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libuiohook: init at 1.2.2
Date: Sat, 16 Jul 2022 00:30:09 +0000
Message-ID: <181660.rc922589103@nixpkgs.nixlore.dev>
In-Reply-To: <181660.patch.4f82bcc82254@nixpkgs.nixlore.dev>
References: <181660@nixpkgs.nixlore.dev> <181660.patch.4f82bcc82254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181660#discussion_r922589103
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/libuiohook.nix b/nixos/tests/libuiohook.nix
> @@ -0,0 +1,21 @@
> [...]
> +        test-support.displayManager.auto.user = user.name;
> +      };
> +
> +  testScript = { nodes, ... }:
> +    let user = nodes.client.config.users.users.alice;
> +    in ''
> +      client.wait_for_x()
> +      client.execute("su - alice -c ${pkgs.libuiohook.test}/share/uiohook_tests >&2 &")

I think it would be more appropriate to use `succeed` here.

> Execute a shell command, raising an exception if the exit status is not zero, otherwise returning the standard output. Similar to `execute`, except that the timeout is `None` by default.

```suggestion
      client.succeed("su - alice -c ${pkgs.libuiohook.test}/share/uiohook_tests >&2 &")
```
