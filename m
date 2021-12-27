From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/remove-old-aliases.py: script to remove aliases older than $date
Date: Mon, 27 Dec 2021 01:44:20 +0000
Message-ID: <152162.c1001284582@nixpkgs.nixlore.dev>
In-Reply-To: <152162@nixpkgs.nixlore.dev>
References: <152162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152162#issuecomment-1001284582
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i rewrote it in python,
here is the perl script for anyone curious
```perl
#!/usr/bin/env nix-shell
#!nix-shell -i perl -p perl perlPackages.ListMoreUtils perlPackages.RegexpCommontime
use strict;
use warnings;
use English;
use Cwd qw(abs_path);
use Carp qw(croak);
use Regexp::Common qw(time);
use List::MoreUtils qw(any);
use File::Copy qw(move);
use experimental 'switch';
use 5.034;
our $VERSION = 1; # PerlCritic wanted this

my $aliasfilename;
my $cutoffdate;
my $dryrun;

for (my $n = 0; $n < scalar @ARGV; $n++) {
    my $arg = $ARGV[$n];
    given ($arg) {
        when ( $_ eq "--year") {
            $n++;
            $cutoffdate = $ARGV[$n];
            croak "--year’ requires an argument" unless defined $cutoffdate;
        };
        when ( $_ eq "--file") {
            $n++;
            $aliasfilename = abs_path($ARGV[$n]);
            croak "--file’ requires an argument" unless defined $aliasfilename;
        };
        when ( $_ eq "--dry-run") {
            $dryrun = 1;
        };
        default { croak "usage ex: --year 2020 --file aliases.nix | optional --dry-run"; }
    };
};

croak "no filename" if not defined $aliasfilename;
croak "no year" if not defined $cutoffdate;
my @dateline;
my @onlyrow;
my @separateline;
my @sorted0;
my @sorted1;

sub getdatelines {
    open my $fh, '<:', $aliasfilename
        or croak "Could not open file $aliasfilename $ERRNO";
    while (my $row = <$fh>) {
        chomp $row;
        if ( $row =~ /=.+$RE{time}{ymd}/sm ) {
            my @dates = $row =~ /$RE{time}{ymd}{-keep}/smx;
            my $date = "$dates[0]";
            if ($date lt $cutoffdate) {
                push @dateline, "$date | $INPUT_LINE_NUMBER | $row";
                push @onlyrow, $row;
            };
        };
        # dates that are not on the same line as the assignment
        if ( $row =~ /^(?:(?!=).)*$RE{time}{ymd}/smx ) {
            my @dates = $row =~ /$RE{time}{ymd}{-keep}/smx;
            my $date = "$dates[0]";
            if ($date lt $cutoffdate) {
                push @separateline, "$date | $INPUT_LINE_NUMBER | $row";
            };
        };
    };

    close $fh or croak "Could not close $aliasfilename $ERRNO";

    push @sorted0, sort @dateline;
    push @sorted1, sort @separateline;
    foreach (@sorted0) {
        say;
    };
    if (@sorted1) {
        say "========== on separate line, remove or fix manually ==========";
        foreach (@sorted1) {
            say;
        };
    };
    return;
};
getdatelines();

sub writefile {
    open my $fh, '<:', $aliasfilename
        or croak "Could not open file $aliasfilename $ERRNO";
    open my $writefh, '>:', "$aliasfilename.raliases"
        or croak "Could not open file $aliasfilename.raliases $ERRNO";
    while (my $row = <$fh>) {
        chomp $row;
        my $quoted = quotemeta "$row";
        # filter the dates older than $cutoffdate out
        if (!any { /^$quoted/sm } @onlyrow) {
            say {$writefh} $row;
        } elsif ($row =~ /^\s*$/sm) {
            # ^ if row is just a newline. for some reason the say above does not print those.
            say {$writefh} "$row";
        };
    };

    close $fh or croak "Could not close $aliasfilename $ERRNO";
    close $writefh or croak "Could not close $aliasfilename.raliases $ERRNO";

    move("$aliasfilename.raliases", $aliasfilename) or croak "Move operation failed $ERRNO";
    return;
};

writefile() unless $dryrun;
```
