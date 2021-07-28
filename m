From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd v249
Date: Wed, 28 Jul 2021 03:08:52 +0000
Message-ID: <131618.c887974404@nixpkgs.nixlore.dev>
In-Reply-To: <131618@nixpkgs.nixlore.dev>
References: <131618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131618#issuecomment-887974404
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error looks like it's coming from here
```
  procps = if stdenv.isLinux
    then callPackage ../os-specific/linux/procps-ng { }
    else unixtools.procps;
```
on non linux systems you can't call procps with the override.

I wonder why the ci is trying to build this for non-linux environments.
