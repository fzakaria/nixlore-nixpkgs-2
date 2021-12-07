From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: Restart systemd when system.conf is changed
Date: Tue, 07 Dec 2021 12:19:22 +0000
Message-ID: <149342.c987874179@nixpkgs.nixlore.dev>
In-Reply-To: <149342@nixpkgs.nixlore.dev>
References: <149342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149342#issuecomment-987874179
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NOTE: I'd consider using File::Spec rather than Cwd::abs_path since abs_path won't resolve the path to a file if it's parent directory doesn't exist (which is probably the reason for `// "/unknown"`). 

```perl
use Cwd qw(abs_path);
use File::Spec;

chdir("/");
my $a = abs_path("non-existing-dir/file");
my $b = File::Spec->rel2abs("non-existing-dir/file");

warn "a: $a\n";
warn "b: $b\n";

```

Returns:

```
a: 
b: /non-existing-dir/file

```
