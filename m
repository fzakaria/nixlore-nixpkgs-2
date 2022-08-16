From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test/systemd-machinectl: Add auto-start test
Date: Tue, 16 Aug 2022 05:44:09 +0000
Message-ID: <186310.rc946357602@nixpkgs.nixlore.dev>
In-Reply-To: <186310.rc946017729@nixpkgs.nixlore.dev>
References: <186310@nixpkgs.nixlore.dev> <186310.rc946017729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186310#discussion_r946357602
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-machinectl.nix b/nixos/tests/systemd-machinectl.nix
> @@ -59,8 +59,19 @@ import ./make-test-python.nix (
>        machine.succeed("machinectl start ${containerName}");
>        machine.wait_until_succeeds("systemctl -M ${containerName} is-active default.target");
>  
> +      # Test nss_mymachines without nscd
> +      machine.succeed("LD_LIBRARY_PATH=\"/run/current-system/sw/lib\" getent -s hosts:mymachines hosts ${containerName}");

The library directory contains the libnss_mymachines.so which getent shall use for host resolution. ... I applied your suggested change.
