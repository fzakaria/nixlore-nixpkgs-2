From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: better check that withPerl=false prevents perl reference
Date: Thu, 27 Jan 2022 02:32:22 +0000
Message-ID: <156776.c1022788451@nixpkgs.nixlore.dev>
In-Reply-To: <156776@nixpkgs.nixlore.dev>
References: <156776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156776#issuecomment-1022788451
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not keep the `disallowedReferences` to keep this from regressing again? Looking at #19965 it seems like it has in the past.

If the goal is to prevent dependency on `buildPackages.perl` spliced from the `nativeBuildInputs`, then it's probably need to be spelled out in `disallowedReferences` explicitly (not just `perl`) and unconditionally with respect to `withPerl`. At that point we might as well set `strictDeps = true;`.
