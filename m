From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cagebreak: init at 1.4.2
Date: Mon, 05 Oct 2020 02:46:55 +0000
Message-ID: <99604.rc499323924@nixpkgs.nixlore.dev>
In-Reply-To: <99604.patch.c9cea8264e5b@nixpkgs.nixlore.dev>
References: <99604@nixpkgs.nixlore.dev> <99604.patch.c9cea8264e5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99604#discussion_r499323924
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cagebreak.nix b/nixos/tests/cagebreak.nix
> @@ -0,0 +1,81 @@
> [...]
> +  in ''
> +    start_all()
> +    machine.wait_for_unit("multi-user.target")
> +    # with subtest("ensure cagebreak starts"):
> +    machine.wait_for_file("/run/user/${toString user.uid}/wayland-0.lock")
> +    # with subtest("ensure xwayland works with xterm"):
> +    # machine.send_key("ctrl-t")
> +    # machine.send_key("t")

maybe it would be a good idea to test something that doesn't need xwayland as well
