From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Run userActivationScripts at login
Date: Tue, 16 Feb 2021 18:56:02 +0000
Message-ID: <113241.rc577061721@nixpkgs.nixlore.dev>
In-Reply-To: <113241.rc576484572@nixpkgs.nixlore.dev>
References: <113241@nixpkgs.nixlore.dev> <113241.rc576484572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113241#discussion_r577061721
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/user-activation-scripts.nix b/nixos/tests/user-activation-scripts.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +    machine.wait_for_unit("multi-user.target")
> +    machine.wait_for_unit("getty@tty1.service")
> +    machine.wait_until_tty_matches(1, "login: ")
> +    machine.send_chars("alice\n")
> +    machine.wait_until_tty_matches(1, "Password: ")
> +    machine.send_chars("pass1\n")
> +    machine.send_chars('echo login""ok\n')

Ah, that makes sense, got it. Thanks for the explanation (and for changing it to `touch` for easier understanding).
