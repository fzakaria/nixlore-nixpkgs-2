From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages: restore meta.position
Date: Thu, 10 Feb 2022 02:08:49 +0000
Message-ID: <158856.c1034415963@nixpkgs.nixlore.dev>
In-Reply-To: <158856@nixpkgs.nixlore.dev>
References: <158856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158856#issuecomment-1034415963
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

evaluation performance is within margin of error:

```
[17:54:58] jon@jon-desktop /home/jon/projects/nixpkgs (perl-position)
$ time nix-env -f . -I nixpkgs=$src -qa --meta --json --arg config 'import ./pkgs/top-level/packages-config.nix' > packages.perl-position.json

real	0m17.446s
user	0m16.514s
sys	0m1.114s
[18:01:58] jon@jon-desktop /home/jon/projects/nixpkgs (perl-position)
$ git co master
Switched to branch 'master'
Your branch is up to date with 'origin/master'.
[18:02:04] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ time nix-env -f . -I nixpkgs=$src -qa --meta --json --arg config 'import ./pkgs/top-level/packages-config.nix' > packages.perl-position.json

real	0m17.819s
user	0m16.818s
sys	0m1.141s
```
