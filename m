From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam: add support for pam_gnupg
Date: Wed, 14 Oct 2020 10:48:43 +0000
Message-ID: <97726.c708322865@nixpkgs.nixlore.dev>
In-Reply-To: <97726@nixpkgs.nixlore.dev>
References: <97726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97726#issuecomment-708322865
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you confirm that you have something like:

Yes.

> Also, have you made sure that your login password and your GPG password are the same?

That wasn't the case when I wrote my previous comment, but even now that it is, it's not working. What I expect to work is the `gpg-agent` to have a "password cached" (Using `gpg --decrypt` after login, I expect it to not ask me for a password (considering also the modifications to `gpg-agent.conf`). I also couldn't find any mentions of `pam_gnupg.so` in `journalctl --boot | grep pam`:

```
Oct 14 12:17:53 ZENIX systemd[1126]: pam_unix(systemd-user:session): session opened for user gdm by (uid=0)
Oct 14 12:18:15 ZENIX gdm-password][1731]: gkr-pam: unable to locate daemon control file
Oct 14 12:18:15 ZENIX gdm-password][1731]: gkr-pam: stashed password to try later in open session
Oct 14 12:18:15 ZENIX gdm-password][1731]: pam_unix(gdm-password:session): session opened for user doron by (uid=0)
Oct 14 12:18:15 ZENIX systemd[1737]: pam_unix(systemd-user:session): session opened for user doron by (uid=0)
Oct 14 12:18:15 ZENIX gdm-password][1731]: gkr-pam: gnome-keyring-daemon started properly and unlocked keyring
```

Gnome keyring is failing there is due to the fact my `login` gnome keyring store uses my old login password.
