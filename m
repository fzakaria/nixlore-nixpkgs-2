From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/installer: enable sshd by default
Date: Thu, 03 Sep 2020 20:29:53 +0000
Message-ID: <96991.rc483237167@nixpkgs.nixlore.dev>
In-Reply-To: <96991.patch.a5872edf2f61@nixpkgs.nixlore.dev>
References: <96991@nixpkgs.nixlore.dev> <96991.patch.a5872edf2f61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96991#discussion_r483237167
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/installation-device.nix b/nixos/modules/profiles/installation-device.nix
> @@ -51,22 +51,23 @@ with lib;
> [...]
>        The "nixos" and "root" accounts have empty passwords.
>  
> -      Type `sudo systemctl start sshd` to start the SSH daemon.
> -      You then must set a password for either "root" or "nixos"
> -      with `passwd` to be able to login.
> +      An ssh daemon is running. You then must set a password
> +      for either "root" or "nixos" with `passwd` or add an ssh key
> +      to /root/.ssh/authorized_keys be able to login.

Shouldn't we recommend they add the key to the *nixos* user instead?

The thought comes from the fact we're running the installation media using the *nixos* user, and not *root* anymore.
