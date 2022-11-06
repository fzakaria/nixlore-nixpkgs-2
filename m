From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] lispPackagesLite: pure Nix: Common Lisp modules without QuickLisp
Date: Sun, 06 Nov 2022 20:37:17 +0000
Message-ID: <199851.c1304888415@nixpkgs.nixlore.dev>
In-Reply-To: <199851@nixpkgs.nixlore.dev>
References: <199851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199851#issuecomment-1304888415
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's much to digest in this reply so I will ponder a while and get back to you after more experimentation.

Meanwhile:

> Well, the question is a PoC _of what_…

The core of this implementation is the automatic deduplication of lisp dependencies when two separate systems are supplied by the same source derivation. This is a way to solve "the cl-async issue" which is present in lisp-modules-new (because it includes the same source multiple times for different systems).

The systems.txt file makes no distinction between "exported" and "private" systems, which is a problem when combined with an immutable /nix/store/.
