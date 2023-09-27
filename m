From: "AndrewKvalheim" <AndrewKvalheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gourmand: init at 1.0.0, +dependency
Date: Wed, 27 Sep 2023 00:04:23 +0000
Message-ID: <151923.c1736461625@nixpkgs.nixlore.dev>
In-Reply-To: <151923@nixpkgs.nixlore.dev>
References: <151923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151923#issuecomment-1736461625
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve been able to run Gourmand by just providing SQLAlchemy 1.4 again: https://github.com/NixOS/nixpkgs/compare/master...AndrewKvalheim:nixpkgs:gourmand

It looks like several packages do the same—

- [buildbot](https://github.com/NixOS/nixpkgs/blob/d76e8633bfe92a60e59aa1b4074c65f0bee436a9/pkgs/development/tools/continuous-integration/buildbot/default.nix#L9-L20)
- [calibre-web](https://github.com/NixOS/nixpkgs/blob/d76e8633bfe92a60e59aa1b4074c65f0bee436a9/pkgs/servers/calibre-web/default.nix#L11-L22)
- [ceph](https://github.com/NixOS/nixpkgs/blob/d76e8633bfe92a60e59aa1b4074c65f0bee436a9/pkgs/tools/filesystems/ceph/default.nix#L168-L179)
- [csvkit](https://github.com/NixOS/nixpkgs/blob/d76e8633bfe92a60e59aa1b4074c65f0bee436a9/pkgs/tools/text/csvkit/default.nix#L9-L20)
- [ntfy](https://github.com/NixOS/nixpkgs/blob/d76e8633bfe92a60e59aa1b4074c65f0bee436a9/pkgs/tools/misc/ntfy/default.nix#L20-L32)
- [pyca](https://github.com/NixOS/nixpkgs/blob/d76e8633bfe92a60e59aa1b4074c65f0bee436a9/pkgs/applications/video/pyca/default.nix#L13-L25)

—so maybe there’s a need for a shared `sqlalchemy_1`?
