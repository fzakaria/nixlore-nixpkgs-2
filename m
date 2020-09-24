From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/update-users-groups: /etc/shadow owned by root:shadow
Date: Thu, 24 Sep 2020 21:09:58 +0000
Message-ID: <98676.c698590030@nixpkgs.nixlore.dev>
In-Reply-To: <98676@nixpkgs.nixlore.dev>
References: <98676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98676#issuecomment-698590030
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```perl
> chown getpwnam "root", getgrnam "shadow", "/etc/shadow";
> ```

This might be because `getpwnam` and `getgrnam` are called in list context sending a list of 10 items to chown:

```
perl -MData::Dumper -E 'say Dumper getpwnam "root", getgrnam "shadow", "/etc/shadow"'
$VAR1 = 'root';
$VAR2 = 'x';
$VAR3 = 0;
$VAR4 = 0;
$VAR5 = '';
$VAR6 = '';
$VAR7 = 'System administrator';
$VAR8 = '/root';
$VAR9 = '/run/current-system/sw/bin/bash';
$VAR10 = '/etc/shadow';
```

As you point out, the patch with `my $uid = getpwnam "root";` calls it in scalar context which returns what's expected. :) 

```
$ perldoc -f getpwnam
[..]        
            In scalar context, you get the name, unless the function was a
            lookup by name, in which case you get the other thing, whatever
            it is. (If the entry doesn't exist you get the undefined value.)
[..]
```

ADD: Scoping `$uid` and `$gid` is reasonable, since it makes it clear that the variables are not used elsewhere.
