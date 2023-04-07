From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Fri, 07 Apr 2023 23:08:56 +0000
Message-ID: <178717.c1500713808@nixpkgs.nixlore.dev>
In-Reply-To: <178717@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#issuecomment-1500713808
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use a temporary store instead of GC, and rather than a
shell to prime you can just set jobs to 0:

  TMPSTORE=$(mktemp -d)
  nix-build -A hello --store $TMPSTORE -j 0
  time nix-build -A hello --store $TMPSTORE --offline --no-out-link
