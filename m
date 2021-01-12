From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slimserver >= 7.9.2 fails to install plugins due to a missing dependency (Net::HTTPS::NB)
Date: Tue, 12 Jan 2021 12:34:44 +0000
Message-ID: <108617.c758627228@nixpkgs.nixlore.dev>
In-Reply-To: <108617@nixpkgs.nixlore.dev>
References: <108617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108617#issuecomment-758627228
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @phile314,

thanks for the hint! I've recently tried the following (in bash):

```
[nixos@nixos:~/source/nix/slimserver-includes]$ head -1 /nix/store/1jd84fkqqf432wsf48lb2s5rr2fblkim-perl5.32.0-slimserver-8.1.0/.slimserver.pl-wrapped > test.pl

[nixos@nixos:~/source/nix/slimserver-includes]$ echo "use IO::Socket::SSL;" >> test.pl

[nixos@nixos:~/source/nix/slimserver-includes]$ chmod +x test.pl

[nixos@nixos:~/source/nix/slimserver-includes]$ ./test.pl
```

...and could not reproduce the issue in this way. Is this behavior consistent with your theory?

( If I run the same code without the shebang from `.slimserver.pl-wrapped`, I see the same error: )

```
perl -e 'use IO::Socket::SSL;'
Can't locate IO/Socket/SSL.pm in @INC (you may need to install the IO::Socket::SSL module) (@INC contains: /nix/store/m7dqfvi7dv7q3774jhxf5lza3i47jgaa-perl-5.32.0/lib/perl5/site_perl/5.32.0/aarch64-linux-thread-multi /nix/store/m7dqfvi7dv7q3774jhxf5lza3i47jgaa-perl-5.32.0/lib/perl5/site_perl/5.32.0 /nix/store/m7dqfvi7dv7q3774jhxf5lza3i47jgaa-perl-5.32.0/lib/perl5/5.32.0/aarch64-linux-thread-multi /nix/store/m7dqfvi7dv7q3774jhxf5lza3i47jgaa-perl-5.32.0/lib/perl5/5.32.0) at -e line 1.
BEGIN failed--compilation aborted at -e line 1.
```
