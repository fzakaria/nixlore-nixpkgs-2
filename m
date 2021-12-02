From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Thu, 02 Dec 2021 15:22:19 +0000
Message-ID: <104457.c984728161@nixpkgs.nixlore.dev>
In-Reply-To: <104457@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#issuecomment-984728161
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil, I cannot reproduce: `t/lei_to_mail.t` succeeds for me.
Could you put `doCheck=false` in `pkgs/servers/mail/public-inbox/default.nix` in order to run the test verbosely:
```shell
$ nix develop -f . public-inbox

$ unpackPhase
unpacking source archive /nix/store/z6h1jlcn8qsrm8225jhi56vm87aj8y7h-public-inbox-1.7.0.tar.gz
source root is public-inbox-1.7.0
setting SOURCE_DATE_EPOCH to timestamp 1636012307 of file public-inbox-1.7.0/xt/stress-sharedkv.t

$ perl -I$(nix eval --raw -f . public-inbox.out)/lib/perl5/site_perl public-inbox-1.7.0/t/lei_to_mail.t
ok 1 - use PublicInbox::LeiToMail;
ok 2 - trailing LF in normal mboxcl2
ok 3 - Status: set by eml2mboxcl2
ok 4 - X-Status: set by eml2mboxcl2
ok 5 - From not escaped eml2mboxcl2
ok 6 - eml2mboxcl2 only has one Content-Length header
ok 7 - eml2mboxcl2 Content-Length matches
ok 8 - trailing LF added by eml2mboxcl2 when original lacks EOL
ok 9 - From not escaped by eml2mboxcl2
ok 10 - trailing CRLF added eml2mboxcl2 by original lacks EOL
ok 11 - From not escaped by eml2mboxcl2
ok 12 - eml2mboxcl2 Content-Length matches
ok 13 - trailing LF in normal mboxrd
ok 14 - Status: set by eml2mboxrd
ok 15 - X-Status: set by eml2mboxrd
ok 16 - From escaped once by eml2mboxrd
ok 17 - eml2mboxrd clobbered Content-Length
ok 18 - trailing LF added by eml2mboxrd when original lacks EOL
ok 19 - From escaped once by eml2mboxrd
ok 20 - trailing CRLF added eml2mboxrd by original lacks EOL
ok 21 - From escaped once by eml2mboxrd
ok 22 - From escaped again by eml2mboxrd
ok 23 - trailing LF in normal mboxcl
ok 24 - Status: set by eml2mboxcl
ok 25 - X-Status: set by eml2mboxcl
ok 26 - From escaped once by eml2mboxcl
ok 27 - eml2mboxcl only has one Content-Length header
ok 28 - eml2mboxcl Content-Length matches
ok 29 - trailing LF added by eml2mboxcl when original lacks EOL
ok 30 - From escaped once by eml2mboxcl
ok 31 - trailing CRLF added eml2mboxcl by original lacks EOL
ok 32 - From escaped once by eml2mboxcl
ok 33 - eml2mboxcl Content-Length matches
ok 34 - trailing LF in normal mboxo
ok 35 - Status: set by eml2mboxo
ok 36 - X-Status: set by eml2mboxo
ok 37 - From escaped once by eml2mboxo
ok 38 - eml2mboxo clobbered Content-Length
ok 39 - trailing LF added by eml2mboxo when original lacks EOL
ok 40 - From escaped once by eml2mboxo
ok 41 - trailing CRLF added eml2mboxo by original lacks EOL
ok 42 - From escaped once by eml2mboxo
ok 43 - mboxcl round-trips through storable
ok 44 - write_cb returned callback
ok 45 - empty file created
ok 46 - wrote content
ok 47 - mboxcl round-trips through storable
ok 48 - truncated mbox destination
ok 49 - wrote identical content
ok 50 # skip Inline::C unconfigured/missing (mkdir -p ~/.cache/public-inbox/inline-c) OR Socket::MsgHdr missing
ok 51 # skip Inline::C unconfigured/missing (mkdir -p ~/.cache/public-inbox/inline-c) OR Socket::MsgHdr missing
ok 52 - decompressor for .gz
ok 53 - mboxcl round-trips through storable
ok 54 - gz works unlocked
ok 55 - mboxcl round-trips through storable
ok 56 - gz matches with lock
ok 57 - mboxcl round-trips through storable
ok 58 - augmented gz
ok 59 - original preserved gz
ok 60 - mboxcl round-trips through storable
ok 61 - previous messages preserved
ok 62 - augmented gz (atomic)
ok 63 - decompressor for .bz2
ok 64 - mboxcl round-trips through storable
ok 65 - bz2 works unlocked
ok 66 - mboxcl round-trips through storable
ok 67 - bz2 matches with lock
ok 68 - mboxcl round-trips through storable
ok 69 - augmented bz2
ok 70 - original preserved bz2
ok 71 - mboxcl round-trips through storable
ok 72 - previous messages preserved
ok 73 - augmented bz2 (atomic)
ok 74 - decompressor for .xz
ok 75 - mboxcl round-trips through storable
ok 76 - xz works unlocked
ok 77 - mboxcl round-trips through storable
ok 78 - xz matches with lock
ok 79 - mboxcl round-trips through storable
ok 80 - augmented xz
ok 81 - original preserved xz
ok 82 - mboxcl round-trips through storable
ok 83 - previous messages preserved
ok 84 - augmented xz (atomic)
ok 85 - mboxo round-trips through storable
ok 86 - only one message written
ok 87 - mboxo round-trips through storable
ok 88 - augmented mboxo
ok 89 - original message preserved
ok 90 - new message appended
ok 91 - mboxrd round-trips through storable
ok 92 - message written to stdout
ok 93 - mboxo round-trips through storable
ok 94 - message written to FIFO
ok 95 - maildir round-trips through storable
ok 96 - got Maildir callback
ok 97 - wrote to Maildir
ok 98 - maildir round-trips through storable
ok 99 - wrote one new file
ok 100 - old file clobbered
ok 101 - wrote new file to Maildir
ok 102 - maildir round-trips through storable
ok 103 - old file still there
ok 104 - 1 new file written (b4dc0ffee skipped)
ok 105 - old file untouched
ok 106 - new file written
1..106
```

`Use of uninitialized value in open at t/lei_to_mail.t line 263.` points to:
```perl
   75 my ($tmpdir, $for_destroy) = tmpdir();
...
  253 { # Maildir support
  254     my $mdr = PublicInbox::MdirReader->new;
  255     my $md = "$tmpdir/maildir/";
  256     my $wcb = $wcb_get->('maildir', $md);
  257     is(ref($wcb), 'CODE', 'got Maildir callback');
  258     my $b4dc0ffee = { blob => 'badc0ffee', kw => [] };
  259     $wcb->(\(my $x = $buf), $b4dc0ffee);
  260 
  261     my @f;
  262     $mdr->maildir_each_file($md, sub { push @f, shift });
  263     open my $fh, $f[0] or BAIL_OUT $!;
```
