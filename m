From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam: add support for pam_gnupg
Date: Wed, 23 Sep 2020 13:37:06 +0000
Message-ID: <97726.c697369242@nixpkgs.nixlore.dev>
In-Reply-To: <97726@nixpkgs.nixlore.dev>
References: <97726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97726#issuecomment-697369242
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It adds the corresponding lines to `/etc/pam.d/{login,i3lock,i3lock-color}`:

```
# Authentication management.
...
auth optional /nix/store/qs5in5w7b0naw831qbwh9gn6x33iqwpi-pam_gnupg-0.1/lib/security/pam_gnupg.so store-only
...
# Session management.
...
session optional /nix/store/qs5in5w7b0naw831qbwh9gn6x33iqwpi-pam_gnupg-0.1/lib/security/pam_gnupg.so no-autostart
```
 (actually, it seems on my system `i3lock-color` is a symlink to `i3lock`); the `pam` module itself is quite confusing, which is what I meant by the interface is quite rough…

It absolutely needs to go into `/etc/pam.d/login`, because the whole point is your login password gets forwarded to gpg-agent. It's in `/etc/pam.d/i3lock` for a similar reason; the idea being that when i3lock starts it can flush your password from gpg-agent, and when you unlock it can forward your password again.
