From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixVersions.nix_2_10: init at 2.10.0
Date: Wed, 13 Jul 2022 02:28:22 +0000
Message-ID: <181180.c1182695202@nixpkgs.nixlore.dev>
In-Reply-To: <181180@nixpkgs.nixlore.dev>
References: <181180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181180#issuecomment-1182695202
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case anyone else also need a standalone script to update `nix-fallback-paths.nix`
```perl
#! /usr/bin/env nix-shell
#! nix-shell -i perl -p perl perlPackages.LWPUserAgent perlPackages.LWPProtocolHttps

use strict;
use JSON::PP;
use LWP::UserAgent;

my $evalId = $ARGV[0] or die "Usage: $0 EVAL-ID\n";

sub fetch {
    my ($url, $type) = @_;

    my $ua = LWP::UserAgent->new;
    $ua->default_header('Accept', $type) if defined $type;

    my $response = $ua->get($url);
    die "could not download $url: ", $response->status_line, "\n" unless $response->is_success;

    return $response->decoded_content;
}

my $evalUrl = "https://hydra.nixos.org/eval/$evalId";

sub getStorePath {
    my ($jobName) = @_;
    my $buildInfo = decode_json(fetch("$evalUrl/job/$jobName", 'application/json'));
    return $buildInfo->{buildoutputs}->{out}->{path} or die "cannot get store path for '$jobName'";
}

print("{\n" .
      "  x86_64-linux = \"" . getStorePath("build.x86_64-linux") . "\";\n" .
      "  i686-linux = \"" . getStorePath("build.i686-linux") . "\";\n" .
      "  aarch64-linux = \"" . getStorePath("build.aarch64-linux") . "\";\n" .
      "  x86_64-darwin = \"" . getStorePath("build.x86_64-darwin") . "\";\n" .
      "  aarch64-darwin = \"" . getStorePath("build.aarch64-darwin") . "\";\n" .
      "}\n");
```
