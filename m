From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to authenticate with gpg on ssh session with initrd gpgcard option activated
Date: Sun, 13 Feb 2022 12:16:19 +0000
Message-ID: <106563.c1038067027@nixpkgs.nixlore.dev>
In-Reply-To: <106563@nixpkgs.nixlore.dev>
References: <106563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106563#issuecomment-1038067027
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just faced into the similar issue while trying to create a key, and it's horrible. Ok, I'm on `nixos-21.05` and can confirm that I see an invalid pinentry path in the `gpgconf`'s output and also that `gpg` starts another version of gpg-agent with no `--pinentry-program` flag used by systemd of nixos.

Here is a quick workaround that I am using to generate the damn gpg key:

1. Install `pinentry` manually, write down the full path to the pinentry
2. Run gpg-daemon in a daemon-shell mode. For me it seems important to
    - Switch the TERM to `linux` (I used xterm-kitty)
    - Set LANG=C to disable the localization because I would otherwise get a repeating 'Enter your password' window
    Here is the command:
    ```sh
    $ TERM=linux LANG=C gpg-agent --pinentry-program /nix/store/297r9wmbsd0n51bx155dml93bdirn87p-pinentry-1.1.0/bin/pinentry  --daemon /bin/sh
    ```
3. The agent will the open a shell where the environment is set correctly so I could call run a task which requires passwords, e.g.
    `gpg --yes --quick-gen-key 'Me <email@ser.org>' default default never`
   - But `gpgconf --check-programs` still outputs incorrect path for pinentry, thinking that it is in the gpg's root
