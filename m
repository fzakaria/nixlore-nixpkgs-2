From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lvm2 blkdeactivate shell script has incorrect hardcoded paths
Date: Wed, 19 May 2021 12:43:14 +0000
Message-ID: <123639.c844068355@nixpkgs.nixlore.dev>
In-Reply-To: <123639@nixpkgs.nixlore.dev>
References: <123639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123639#issuecomment-844068355
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could just replace them with the proper store paths during the build, but that 

1. could lead to closure bloat
2. leads to a dependency cycle/infinite recursion when pulling in `util-linux` (not `util-linuxMinimal`) or `mdadm`
