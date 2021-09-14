From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installers/tools: add test for system.disableInstallerTools option
Date: Tue, 14 Sep 2021 16:57:51 +0000
Message-ID: <137484.rc708464663@nixpkgs.nixlore.dev>
In-Reply-To: <137484.patch.92139c204542@nixpkgs.nixlore.dev>
References: <137484@nixpkgs.nixlore.dev> <137484.patch.92139c204542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137484#discussion_r708464663
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/disable-installer-tools.nix b/nixos/tests/disable-installer-tools.nix
> @@ -0,0 +1,26 @@
> [...]
> +      machine.wait_for_unit("multi-user.target")
> +      machine.wait_until_succeeds("pgrep -f 'agetty.*tty1'")
> +
> +      with subtest("nixos installer tools should not be included"):
> +          machine.fail("which nixos-rebuild")
> +          machine.fail("which nixos-install")
> +          machine.fail("which nixos-generate-config")
> +

```suggestion
          machine.fail("which nixos-enter")
          machine.fail("which nixos-version")
          machine.fail("which nixos-build-vms")

```
