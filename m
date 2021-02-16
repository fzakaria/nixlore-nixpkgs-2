From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Run userActivationScripts at login
Date: Tue, 16 Feb 2021 18:13:18 +0000
Message-ID: <113241.rc577034510@nixpkgs.nixlore.dev>
In-Reply-To: <113241.rc576484572@nixpkgs.nixlore.dev>
References: <113241@nixpkgs.nixlore.dev> <113241.rc576484572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113241#discussion_r577034510
X-GitHub-Login: chkno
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

The following line waits for `loginok` to appear in the console.  Running `echo loginok` would cause this to appear in the terminal from the terminal echo, not the shell actually executing the command.  By running `echo login""ok` instead, the terminal echo doesn't prematurely trigger the is-the-shell-actually-running check — the shell must actually run to do the quote removal.

I've changed this to an easier-to-quickly-understand file-touch test.  Thanks!
