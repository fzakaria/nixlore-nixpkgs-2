From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: build reproducibly
Date: Tue, 26 Oct 2021 11:45:15 +0000
Message-ID: <142942.c951852610@nixpkgs.nixlore.dev>
In-Reply-To: <142942@nixpkgs.nixlore.dev>
References: <142942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142942#issuecomment-951852610
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in diffoscope
\- is perl from this pr
\+ is perl from nixos-unstable
```diff
 -myhostname='nixpkgs'
 -myuname='nixpkgs'
 +myhostname='localhost'
 +myuname='linux x86_64 gnulinux '
  n='-n'
  need_va_copy='define'
  netdb_hlen_type='size_t'
  netdb_host_type='char *'
  netdb_name_type='const char *'
  netdb_net_type='in_addr_t'
  nm='nm'
 @@ -1148,38 +1148,38 @@
  nvtype='double'
  o_nonblock='O_NONBLOCK'
  obj_ext='.o'
  old_pthread_create_joinable=''
  optimize='-O2'
  orderlib='false'
  osname='linux'
 -osvers='4.14.0'
 +osvers='gnulinux'
```

since the osvers is `gnulinux` maybe it should be left at that instead of changed to a kernel version which might cause issues
`lib/perl5/5.34.0/x86_64-linux-thread-multi/Errno.pm` embeds the osver
now
```perl
"$Config{'archname'}-$Config{'osvers'}" eq
"x86_64-linux-thread-multi-4.14.0" or
	die "Errno architecture (x86_64-linux-thread-multi-4.14.0) does not match executable architecture ($Config{'archname'}-$Config{'osvers'})";

```

nixos-unstable
```perl
"$Config{'archname'}-$Config{'osvers'}" eq
"x86_64-linux-thread-multi-gnulinux" or
	die "Errno architecture (x86_64-linux-thread-multi-gnulinux) does not match executable architecture ($Config{'archname'}-$Config{'osvers'})";
```
