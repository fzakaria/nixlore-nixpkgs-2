From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slimserver >= 7.9.2 fails to install plugins due to a missing dependency (Net::HTTPS::NB)
Date: Tue, 12 Jan 2021 12:43:40 +0000
Message-ID: <108617.c758631606@nixpkgs.nixlore.dev>
In-Reply-To: <108617@nixpkgs.nixlore.dev>
References: <108617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108617#issuecomment-758631606
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for the loading of libraries: I've just run the following:

```
(LD_DEBUG=libs /nix/store/1jd84fkqqf432wsf48lb2s5rr2fblkim-perl5.32.0-slimserver-8.1.0/.slimserver.pl-wrapped 2>&1) > slimserver_libs.log
```

You can find the full output [here](https://gist.github.com/mfrischknecht/79e2a9f33fbf20f959c71895cf30fb37) ([here](https://gist.githubusercontent.com/mfrischknecht/79e2a9f33fbf20f959c71895cf30fb37/raw/9e543c11f0c265c96716777955cfef125856043b/output.log)'s the raw log output).

What catches my eye is this:
```
     22765:     calling init: /nix/store/ik7zbj07gpr8sylyjd386xn9ba874994-perl5.32.0-Net-SSLeay-1.88/lib/perl5/site_perl/5.32.0/aarch64-linux-thread-multi/auto/Net/SSLeay/SSLeay.so
     22765:
Async::HTTP: Unable to load IO::Socket::SSL, will try connecting to SSL servers in non-SSL mode
Base class package "Net::HTTPS::NB" is empty.
    (Perhaps you need to 'use' the module which defines that package first,
    or make that module available in @INC (@INC contains: [...]
```

Does this mean that actually, `SSLeay` is not able to see `IO::Socket::SSL`?

In order to test that out, I've tried the `test.pl` as mentioned above with the following code snippets:

```
use Net::SSLeay;
```


```
use Net::SSLeay;
use IO::Socket::SSL;
```

```
use IO::Socket::SSL;
use Net::SSLeay;
```

...but they all seem to work for me nonetheless. As I mentioned, I'm not really familiar with Perl, its ecosystem and its loading mechanisms, so I feel out of my depth here.
