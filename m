From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.sway: don't use ORC
Date: Wed, 21 Jun 2023 19:12:59 +0000
Message-ID: <238997.rc1237540716@nixpkgs.nixlore.dev>
In-Reply-To: <238997.patch.5bd226bfd912@nixpkgs.nixlore.dev>
References: <238997@nixpkgs.nixlore.dev> <238997.patch.5bd226bfd912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238997#discussion_r1237540716
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sway.nix b/nixos/tests/sway.nix
> @@ -117,16 +158,24 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
> [...]
> +    swaymsg("exec mkdir -p ~/.gnupg")
> +    swaymsg("exec cp /etc/gpg-agent.conf ~/.gnupg")
> +
> +    swaymsg("exec DISPLAY=INVALID gpg --no-tty --yes --quick-generate-key test", succeed=False)
>      machine.wait_until_succeeds("pgrep --exact gpg")
> -    machine.wait_for_text("Passphrase")
> +    wait_for_window("gpg")
> +    machine.succeed("pgrep --exact gpg")

Hm, it's fine but is this really useful again after waiting for the window (since we already ensured that the process is there before waiting for the window)?
