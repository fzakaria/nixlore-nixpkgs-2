From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.6.1 -> 1.7
Date: Thu, 06 Jan 2022 15:27:47 +0000
Message-ID: <151902.rc779629843@nixpkgs.nixlore.dev>
In-Reply-To: <151902.patch.2e719d1cdab9@nixpkgs.nixlore.dev>
References: <151902@nixpkgs.nixlore.dev> <151902.patch.2e719d1cdab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151902#discussion_r779629843
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sway.nix b/nixos/tests/sway.nix
> @@ -66,30 +80,28 @@ import ./make-test-python.nix ({ pkgs, lib, ...} :
> [...]
>      )
>      machine.wait_for_text("alice@machine")
>      machine.send_chars("test-x11\n")
>      machine.wait_for_file("/tmp/test-x11-exit-ok")
> -    print(machine.succeed("cat /tmp/test-x11.out"))
> -    machine.screenshot("alacritty_glinfo")
> +    machine.copy_from_vm("/tmp/test-x11.out")
> +    machine.screenshot("alacrittyglinfo")

Was the removal of the underscore intentional (below you're using `foot_wayland_info`)?
