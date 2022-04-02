From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtool: fix /usr/bin/file impurity
Date: Sat, 02 Apr 2022 18:56:55 +0000
Message-ID: <166879.c1086701960@nixpkgs.nixlore.dev>
In-Reply-To: <166879@nixpkgs.nixlore.dev>
References: <166879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166879#issuecomment-1086701960
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed three additional patches.  One just expands a comment with more detail, another factors out `needsLibtoolUsrBinFileFix` so it can be referenced by package expressions, and the third uses it to prevent the `curl` expression from breaking the `./configure` script on platforms that need `file` to detect library flags.

As a side effect of the third patch, `file` is now part of the "stuff needed to bootstrap fetchurl" clique.  I've added the boilerplate comment to declare this fact.

Perhaps we should consider including `file` in bootstrap-tools later on.
