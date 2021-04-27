From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg path of pinentry listed by nixos is not installed ...
Date: Tue, 27 Apr 2021 21:45:30 +0000
Message-ID: <97861.c827951675@nixpkgs.nixlore.dev>
In-Reply-To: <97861@nixpkgs.nixlore.dev>
References: <97861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97861#issuecomment-827951675
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know nothing about gpg and only got here because I'm trying to use `nix-sops` to manage secrets for a deploy with `deploy-rs` but...
```
$ systemctl --user status gpg-agent --no-pager -l
● gpg-agent.service - GnuPG cryptographic agent and passphrase cache
     Loaded: loaded (/nix/store/afhs46mg5cn8ckf8hw5nf95kgg4sqbll-gnupg-2.2.27/share/systemd/user/gpg-agent.service; linked-runtime; vendor preset: enabled)
    Drop-In: /nix/store/8ypky0rm7kvvzzc2yvfb7v0w69b4v7nb-user-units/gpg-agent.service.d
             └─overrides.conf
     Active: active (running) since Tue 2021-04-27 23:44:08 CEST; 22s ago
TriggeredBy: ● gpg-agent.socket
             ● gpg-agent-ssh.socket
       Docs: man:gpg-agent(1)
   Main PID: 3012 (gpg-agent)
      Tasks: 1 (limit: 19136)
     Memory: 1.0M
        CPU: 13ms
     CGroup: /user.slice/user-1000.slice/user@1000.service/app.slice/gpg-agent.service
             └─3012 /nix/store/afhs46mg5cn8ckf8hw5nf95kgg4sqbll-gnupg-2.2.27/bin/gpg-agent --supervised --pinentry-program /nix/store/5lr2cryvgbmy0yw2hp6pg3d1162h6n31-pinentry-1.1.0-curses/bin/pinentry

Apr 27 23:44:08 nixos systemd[2505]: Started GnuPG cryptographic agent and passphrase cache.
Apr 27 23:44:08 nixos gpg-agent[3012]: gpg-agent (GnuPG) 2.2.27 starting in supervised mode.
Apr 27 23:44:08 nixos gpg-agent[3012]: using fd 3 for std socket (/run/user/1000/gnupg/S.gpg-agent)
Apr 27 23:44:08 nixos gpg-agent[3012]: using fd 4 for ssh socket (/run/user/1000/gnupg/S.gpg-agent.ssh)
Apr 27 23:44:08 nixos gpg-agent[3012]: listening on: std=3 extra=-1 browser=-1 ssh=4
Apr 27 23:44:25 nixos gpg-agent[3012]: failed to unprotect the secret key: Inappropriate ioctl for device
Apr 27 23:44:25 nixos gpg-agent[3012]: failed to read the secret key
Apr 27 23:44:25 nixos gpg-agent[3012]: command 'PKDECRYPT' failed: Inappropriate ioctl for device <Pinentry>
```
```
  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
    pinentryFlavor = "curses";
  };
```
:(

EDIT: Never mind, it's late and I need sleep now. The error message is different this time, and this error I can handle with
```
export GPG_TTY=$(tty)
```
Changing from `gnome3` to `curses` therefore did the trick for me and solved the no pinentry issue
