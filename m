From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam: add support for pam_gnupg
Date: Wed, 14 Oct 2020 13:51:05 +0000
Message-ID: <97726.c708417410@nixpkgs.nixlore.dev>
In-Reply-To: <97726@nixpkgs.nixlore.dev>
References: <97726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97726#issuecomment-708417410
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought it's `~/.pam-gnupg` - as in your `home.nix`. Switching to it didn't help, I also added the `defaults` to `systemd-user` as well as it seems maybe `gdm` is using it? Don't know.

Here is the output of `gpg -K --with-grip`:
```
/home/doron/.gnupg/pubring.kbx
------------------------------
sec   dsa3072 2019-02-09 [SC]
      988D757E0D84771930E7047EBB1D362238FABF47
      Keygrip = 482908DDD3EAA1CDFD23DDE619D5DA390CF9DD3F
uid           [ unknown] Doron Behar (Password encryptions) <me@doronbehar.com>
ssb   elg3072 2019-02-09 [E]
      Keygrip = A85E4FC6C29CD42DB9DACBB14871FBABAAC9BC95
```
And:
```
$ cat ~/.pam_gnupg
A85E4FC6C29CD42DB9DACBB14871FBABAAC9BC95
```
