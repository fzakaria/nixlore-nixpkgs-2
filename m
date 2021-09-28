From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [For Testing purposes only]
Date: Tue, 28 Sep 2021 14:10:51 +0000
Message-ID: <139514.c929268869@nixpkgs.nixlore.dev>
In-Reply-To: <139514@nixpkgs.nixlore.dev>
References: <139514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139514#issuecomment-929268869
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andychu regarding the extglob changes. I understood from the doc that osh does not support extglob, let me know if I've misunderstood https://github.com/oilshell/oil/blob/master/doc/known-differences.md#extended-glob-vs-negation-of-boolean-expression

There are basically a few usages of this feature through nix
examples
https://github.com/NixOS/nixpkgs/blob/8284fc30c84ea47e63209d1a892aca1dfcd6bdf3/pkgs/applications/science/electronics/hal-hardware-analyzer/default.nix#L19

https://github.com/NixOS/nixpkgs/blob/3b6c3bee9174dfe56fd0e586449457467abe7116/pkgs/development/tools/sourcetrail/python.nix#L49

A lot of the usage I've seen are a glob negation. I'm thinking of replacing those with a for loop a glob and just an if condition to check the file name. Open to suggestions though.
