From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] environment.nix: Split "less -R" into PAGER and LESS
Date: Mon, 03 May 2021 15:04:52 +0000
Message-ID: <110960.c831320299@nixpkgs.nixlore.dev>
In-Reply-To: <110960@nixpkgs.nixlore.dev>
References: <110960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110960#issuecomment-831320299
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I don't have a particularly strong opinion on this, my understanding is that `EDITOR`/`PAGER`/etc are conventionally word-split to allow for arguments to be passed like this. While I can't find a useful source, there are numerous bug reports for software that doesn't do this. Given that these are usually fixed, I think it's safe to assume that splitting is the expected behaviour. I've listed a few examples below.

sudoedit(1)'s handling of `EDITOR`:

```
v@january ~> EDITOR='echo hi' sudoedit /etc/passwd
[sudo] password for v:
hi /var/tmp/passwd.XXxBDZbR
sudoedit: /etc/passwd unchanged
```

From man(1):

```
       MANPAGER, PAGER
              If  $MANPAGER  or  $PAGER is set ($MANPAGER is used in preference), its
              value is used as the name of the program used  to  display  the  manual
              page.   By  default,  less  is used, falling back to cat if less is not
              found or is not executable.

              The value may be a simple command name or a command with arguments, and
              may  use  shell quoting (backslashes, single quotes, or double quotes).
              It may not use pipes to connect multiple commands; if  you  need  that,
              use  a  wrapper script, which may take the file to display either as an
              argument or on standard input.
```
