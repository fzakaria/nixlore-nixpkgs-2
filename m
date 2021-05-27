From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: ati drivers are no longer supported by any kernel >=4.1
Date: Thu, 27 May 2021 18:09:36 +0000
Message-ID: <123972.c849836753@nixpkgs.nixlore.dev>
In-Reply-To: <123972@nixpkgs.nixlore.dev>
References: <123972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123972#issuecomment-849836753
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There shouldn't be a need to pick kernel packages from master.... as the kernel versions should be gettting updated in lockstep

```
[11:06:57] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ nix eval .#linuxPackages_5_10.kernel.version
"5.10.37
[11:07:30] jon@jon-desktop /home/jon/projects/nixpkgs (release-20.09)
$ nix eval .#linuxPackages_5_10.kernel.version
"5.10.37"
```

If a broken nvidia package is forcing people to choose, then we should fix that module.
