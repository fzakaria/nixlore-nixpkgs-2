From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.6.1 -> 1.7
Date: Thu, 06 Jan 2022 21:15:11 +0000
Message-ID: <151902.rc779869903@nixpkgs.nixlore.dev>
In-Reply-To: <151902.rc779629843@nixpkgs.nixlore.dev>
References: <151902@nixpkgs.nixlore.dev> <151902.rc779629843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151902#discussion_r779869903
X-GitHub-Login: Synthetica9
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

no, I was running into another bug (#153766), thought it had something to do with the underscore and never changed it back.
