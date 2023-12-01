From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/restic: add wrapper scripts that set parameters for backup
Date: Fri, 01 Dec 2023 11:40:40 +0000
Message-ID: <251062.c1835980607@nixpkgs.nixlore.dev>
In-Reply-To: <251062@nixpkgs.nixlore.dev>
References: <251062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251062#issuecomment-1835980607
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense. Would be nice if the test would test that as well.

I'm thinking about how to best fix this. Maybe the assignments can be turned into `+=` or `"${n}=\$${n}:${v}"`, but maybe that breaks something else.

Another possible fix could be `PATH=$PATH:${lib.makeBinPath [ pkgs.fuse ]}`.
