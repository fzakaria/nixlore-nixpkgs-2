From: "volhovm" <volhovm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Login and sudo failures possibly due to pam_ccreds issue
Date: Sat, 03 Oct 2020 09:57:44 +0000
Message-ID: <95017.c703078828@nixpkgs.nixlore.dev>
In-Reply-To: <95017@nixpkgs.nixlore.dev>
References: <95017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95017#issuecomment-703078828
X-GitHub-Login: volhovm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem: although my `sudo` works correctly when I enter the valid password, if I make a mistake it outputs `sudo: PAM authentication error: Error in service module` and exits, instead of the usual `Sorry, try again.` and asking me the password again twice. This issue only exist if I turn on Kerberos, that is just commenting out the following solves the issue:

```
  krb5 = {
    enable = true;
    libdefaults.default_realm = "MY.UNI.SERVER";
  };
```

What I see in the logs is this:
```
Oct 03 11:03:57 keshet sudo[27777]: pam_unix(sudo:auth): authentication failure; logname= uid=1000 euid=0 tty=/dev/pts/0 ruser=volhovm rhost=  user=volhovm
Oct 03 11:03:57 keshet sudo[27777]: pam_krb5(sudo:auth): authentication failure; logname=volhovm uid=1000 euid=0 tty=/dev/pts/0 ruser=volhovm rhost=
Oct 03 11:03:57 keshet sudo[27777]: pam_ccreds: failed to open cached credentials "/var/cache/.security.db": No such file or directory
Oct 03 11:04:00 keshet sudo[27777]:  volhovm : PAM authentication error: Error in service module ; TTY=pts/0 ; PWD=/home/volhovm/blablabla ; USER=root ; COMMAND=/run/blablabla
```

I do not remember whether this has been an issue since I started to use Kerberos (almost a year ago), or later after some nixos update. I _suppose_ it could be the latter.
