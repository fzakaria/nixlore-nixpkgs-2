From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages: bump default 5.10 -> 5.15
Date: Tue, 04 Jan 2022 22:03:19 +0000
Message-ID: <152505.c1005203689@nixpkgs.nixlore.dev>
In-Reply-To: <152505@nixpkgs.nixlore.dev>
References: <152505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152505#issuecomment-1005203689
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, bisection on Hydra turned out this to be the cause of a mysterious _evaluation_ [problem](https://hydra.nixos.org/jobset/nixos/unstable-small#tabs-errors), too:
```
{UNKNOWN}: Died at /nix/store/bj4ihx5hnmb51isf59j869wc1mhxqs28-hydra-0.1.20211223.76962bf/bin/.hydra-eval-jobset-wrapped line 779. at /nix/store/w6an5b9802y52k4x2d1cj3ngyx35mfsn-hydra-perl-deps/lib/perl5/site_perl/5.34.0/Catalyst/Model/DBIC/Schema.pm line 526
```

If you have no idea what's wrong, I plan to revert for now in several hours.
