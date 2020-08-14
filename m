From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] systemd: 245.6 -> 246
Date: Fri, 14 Aug 2020 16:34:34 +0000
Message-ID: <94354.rc470731595@nixpkgs.nixlore.dev>
In-Reply-To: <94354.rc470179635@nixpkgs.nixlore.dev>
References: <94354@nixpkgs.nixlore.dev> <94354.rc470179635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94354#discussion_r470731595
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd.nix b/nixos/tests/systemd.nix
> @@ -145,8 +145,8 @@ import ./make-test-python.nix ({ pkgs, ... }: {
>  
>          output = machine.succeed("systemctl show | grep Watchdog")
>          assert "RuntimeWatchdogUSec=30s" in output

@Emantor this is only for per-service watchdog properties, which can be changed via the `sd_notify` protocol, isn't it?

Here, it's specifically the system-wide `RuntimeWatchdogUSec` property which doesn't seem to be honored, `RebootWatchdogUSec` and `KExecWatchdogUSec` are changed, which is really confusing.
