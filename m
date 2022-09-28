From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-09-15
Date: Wed, 28 Sep 2022 17:43:36 +0000
Message-ID: <191339.c1261246998@nixpkgs.nixlore.dev>
In-Reply-To: <191339@nixpkgs.nixlore.dev>
References: <191339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191339#issuecomment-1261246998
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Curiously, cmake-based detection of `protobuf` got broken by switching to later version which uses cmake to build itself (in 6aa094d753).  I can't see the root of the issue, though, and minor updates don't help this (PR #193365).

Here's one log but I might've seen multiple: https://hydra.nixos.org/build/191689965/nixlog/4

EDIT: my bad.  The `p4c` package requests static linking of protobuf and that was removed in our later protobuf package.  I pinged the maintainer over matrix.
