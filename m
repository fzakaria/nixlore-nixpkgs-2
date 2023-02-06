From: "thblt" <thblt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: auto-multiple-choice seems broken
Date: Mon, 06 Feb 2023 12:30:13 +0000
Message-ID: <214724.c1419007183@nixpkgs.nixlore.dev>
In-Reply-To: <214724@nixpkgs.nixlore.dev>
References: <214724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214724#issuecomment-1419007183
X-GitHub-Login: thblt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does that mean that auto-multiple-choice is also broken on non nixos installations ?

No, because on those, the Perl modules AMC needs are on the global `/lib/`, or `/usr/lib`, or whatever.

The NixOS package, OTOH, is a self-contained, so-called "portable" build where everything  (libs, executables, doc…) lives in a single directory. Your issue comes from the fact that AMC tries to detect such a portable build by first looking for a global `/lib`, *then* defaulting to  `./lib` dir iff the former doesn't exist:

``` perl
my $mods_dir="/lib/";
…
if(! -d $mods_dir) {
    my ($volume,$directory,$file) = splitpath(__FILE__);
    my $wd=getcwd();
    my $base_dir=catfile(catpath( $volume, $directory ),updir);
    chdir($base_dir);
    $base_dir=getcwd();
    chdir($wd);
    $mods_dir=catfile($base_dir,'lib');
    if(! -d $ENV{'AMCBASEDIR'}) {
	$ENV{'PERL5LIB'}=catfile($base_dir,'perl').":".$ENV{'PERL5LIB'};
	$ENV{'TEXINPUTS'}=catfile($base_dir,'latex').":".$ENV{'TEXINPUTS'};
	$ENV{'AMCBASEDIR'}=$base_dir;
	$ENV{'PATH'}=$ENV{'PATH'}.":".catfile($base_dir,'bin');
    }
}
```

I think I can solve this by just changing the default lib dir, please don't close the issue.
