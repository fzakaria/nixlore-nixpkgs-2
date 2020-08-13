From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] systemd: 245.6 -> 246
Date: Thu, 13 Aug 2020 18:58:42 +0000
Message-ID: <94354.rc470179635@nixpkgs.nixlore.dev>
In-Reply-To: <94354.patch.618e273861f7@nixpkgs.nixlore.dev>
References: <94354@nixpkgs.nixlore.dev> <94354.patch.618e273861f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94354#discussion_r470179635
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd.nix b/nixos/tests/systemd.nix
> @@ -145,8 +145,8 @@ import ./make-test-python.nix ({ pkgs, ... }: {
>  
>          output = machine.succeed("systemctl show | grep Watchdog")
>          assert "RuntimeWatchdogUSec=30s" in output

For some reason this value isn't actually set, but stays at `0` (the others do get set).

I'm not sure if this is an upstream bug or something only happening inside the VM - maybe someone can take a closer look.
