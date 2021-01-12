From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slimserver >= 7.9.2 fails to install plugins due to a missing dependency (Net::HTTPS::NB)
Date: Tue, 12 Jan 2021 18:59:06 +0000
Message-ID: <108617.c758868158@nixpkgs.nixlore.dev>
In-Reply-To: <108617@nixpkgs.nixlore.dev>
References: <108617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108617#issuecomment-758868158
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just stumbled upon [TraceUse](https://metacpan.org/pod/Devel::TraceUse) and thought, I'd try running it against the wrapped slimserver script. [Here](https://gist.github.com/mfrischknecht/82fb88659985f0ff5de02b248a8654f1) are the results ([here](https://gist.githubusercontent.com/mfrischknecht/82fb88659985f0ff5de02b248a8654f1/raw/738fd3fcd2832fc5baee1f8d442a98eff84e8c73/TraceUse.log), again, is the raw log).

I think I found the culprit. As far as I understand these two bits:

```
  26.    Slim::Utils::OSDetect, Slim/bootstrap.pm line 20
  27.      Slim::Utils::OS::Custom, Slim/Utils/OSDetect.pm line 60 (FAILED)
  28.      Slim::Utils::OS::Linux, Slim/Utils/OSDetect.pm line 83
  29.        base 2.27, Slim/Utils/OS/Linux.pm line 9
[...]
 216.          Net::HTTPS::NB, base.pm line 137 (FAILED)
```

```
 210.  IO::Socket::SSL 2.068, Slim/Networking/Async/Socket/HTTPS.pm line 12
 211.    Net::SSLeay 1.88, IO/Socket/SSL.pm line 19
 212.      AutoLoader 5.74, Net/SSLeay.pm line 26
 ```

It looks like `Slim::Utils::OsDetect > base > Net::HTTPS::NB > (implied) IO::Socket::SSL` fails, whereas `Slim::Networking::Async::Socket::HTTPS > IO::Socket::SSL` succeeds. So, I looked for the `Net::HTTPS::NB` in question and found [this line](https://github.com/Logitech/slimserver/blob/dd356a423f5949c00fa545247920b81208154055/CPAN/Net/HTTPS/NB.pm#L5):

```
use IO::Socket::SSL 0.98;
```

While the included version seems to be 2.068:

```
[nixos@nixos:~/source/nix/slimserver-includes]$ head -1 /nix/store/1jd84fkqqf432wsf48lb2s5rr2fblkim-perl5.32.0-slimserver-8.1.0/.slimserver.pl-wrapped | sed 's/ -I/\n/g' | sort -u | fgrep SSL
/nix/store/clfkwhcbsf9z2q9rzcmadycpqmiyxiy8-perl5.32.0-IO-Socket-SSL-2.068/lib/perl5/site_perl
/nix/store/ik7zbj07gpr8sylyjd386xn9ba874994-perl5.32.0-Net-SSLeay-1.88/lib/perl5/site_perl
```

What I don't understand, though, is how the same package is able to run just fine on my x64 machine. In any case, I'll try to replace the version requirement in this line with the version provided by nixpkgs. If it seems to work, I'll open a PR.
