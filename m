From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtool: fix /usr/bin/file impurity
Date: Tue, 12 Apr 2022 08:29:53 +0000
Message-ID: <166879.c1096353149@nixpkgs.nixlore.dev>
In-Reply-To: <166879@nixpkgs.nixlore.dev>
References: <166879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166879#issuecomment-1096353149
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I think this should work.  Running some rebuilds overnight to be sure.

The new approach applies the `substituteInPlace` regardless of platform.

This let me simplify the top-level addition, which is now called just `replaceUsrBinFile`.  It now checks to see if it is necessary, and fails the build if it is applied unnecessarily.  This will ensure that this new extra dependency gets removed when we upgrade packages to versions that no longer need the hack.
