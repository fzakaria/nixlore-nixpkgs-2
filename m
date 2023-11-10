From: "considerate" <considerate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: streamLayeredImage fail with tar creation error in GitHub Action
Date: Fri, 10 Nov 2023 10:17:37 +0000
Message-ID: <251995.c1805454467@nixpkgs.nixlore.dev>
In-Reply-To: <251995@nixpkgs.nixlore.dev>
References: <251995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251995#issuecomment-1805454467
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jceb
1. nixos-23.05 uses `fakechroot` and not `proot` so that's why it works on the older version of nixos
2. That is correct, this is caused by the build with `proot` (enabled by `enableFakechroot`) fails due to insufficient permissions on some platforms when `/proc` is mounted into the `proot`.
