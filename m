From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/remove-old-aliases.py: script to remove aliases older than $date
Date: Sat, 19 Feb 2022 07:56:49 +0000
Message-ID: <152162.c1045961814@nixpkgs.nixlore.dev>
In-Reply-To: <152162@nixpkgs.nixlore.dev>
References: <152162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152162#issuecomment-1045961814
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > ...but why `perl`?

> is perl not a good language for this? i've just recently started using perl so i chose to write this in it.

Sorry @Artturin I unfortunately missed this PR eariler, so a bit late to the party. I've added some comments on the initial script below.

@aanderse Imho: Perl and Python are both equally good languages for this kind of task. I don't think we should dissuade contributions in a mature systems language unless there are specific reasons for it.
```perl
...
### croak() and friends are mostly useful when writing modules, as errors will be
### in the context of the caller. https://perldoc.perl.org/Carp
###
use Carp qw(croak);
...
### Low-severity perlcritic can be a bit too picky, imho. A $VERSION is
### certainly needed in a vendored module, but imho not really useful in scripts.
###
our $VERSION = 1; # PerlCritic wanted this
...
### Consider using using Getopt::Long (or something more modern like Applify) to
### automatically handle input arguments. The latter also automatically
### usage doc based on expected input arguments.
###
for (my $n = 0; $n < scalar @ARGV; $n++) {
    my $arg = $ARGV[$n];
...
sub getdatelines {
    open my $fh, '<:', $aliasfilename
      or croak "Could not open file $aliasfilename $ERRNO";
    ### chomp() can be used in the while condition directly, but something like
    ###
    ###    use File::Slurp;
    ###    my (@rows) = read_file($aliasfilename);
    ###
    ### .. is perhaps easier to read, and handles exceptions automatically.
    ### Mojo::File is also a nice module to use when dealing with most file
    ### operations.
    ###
    while (my $row = <$fh>) {
        chomp $row;
        if ( $row =~ /=.+$RE{time}{ymd}/sm ) {
          ### You can assign $date directly in the my by setting it up in list
          ### context like this:
          ###
          ###   my ($date) = $row =~ m/=.($RE{time}{ymd}{-keep})/smx;
          ###
            my @dates = $row =~ /$RE{time}{ymd}{-keep}/smx;
```
