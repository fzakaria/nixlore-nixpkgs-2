From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd: provide a typed interface to Exec directives
Date: Sun, 09 Jan 2022 17:59:36 +0000
Message-ID: <154154.rc780813301@nixpkgs.nixlore.dev>
In-Reply-To: <154154.patch.0a6a1fbf5334@nixpkgs.nixlore.dev>
References: <154154@nixpkgs.nixlore.dev> <154154.patch.0a6a1fbf5334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154154#discussion_r780813301
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-escaping.nix b/nixos/tests/systemd-escaping.nix
> @@ -0,0 +1,37 @@
> [...]
> +    machine.wait_for_unit("multi-user.target")
> +    machine.succeed("systemctl start echo.service")
> +    logs = machine.succeed("journalctl -u echo.service -o cat")
> +    assert "a%Nything" in logs
> +    assert "lang=''${LANG}" in logs
> +    assert ";" in logs
> +    assert "/bin/sh -c date" in logs
> +    assert "/nix/store/ij3gw72f4n5z4dz6nnzl1731p9kmjbwr-empty-file" in logs

This is more difficult to write than necessary. While there is some value in including systemd in the loop, I'd be equally happy with a unit test that just greps in some generated unit files.
You could then call `pkgs.nixos { config = .....; }` and check the lines in a `runCommand`. That will run a lot quicker as well. You can put a `callPackage` instead of `handleTest` in `all-tests.nix`.
