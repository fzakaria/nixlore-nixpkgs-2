From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] lispPackagesLite: pure Nix: Common Lisp modules without QuickLisp
Date: Tue, 15 Nov 2022 16:33:21 +0000
Message-ID: <199851.c1315569315@nixpkgs.nixlore.dev>
In-Reply-To: <199851@nixpkgs.nixlore.dev>
References: <199851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199851#issuecomment-1315569315
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The core of this implementation is the automatic deduplication of lisp dependencies when two separate systems are supplied by the same source derivation.
> 
> Does this mean that pre-compilation work is never shared between different «top-level» Common Lisp «targets» (like sets of packages for a shell or something)?

No, that work is in fact shared. It means that if your derivation supplies e.g. optima and optima-ppcre, then if a child derivation includes both separately, the system will find both of them, unify them into a single new derivation (systems-optima_optima-ppcre) with all unified dependencies and compile that. If an entirely different compile relies on both of those as well, it will reuse that.

The source code has a lot of comments, and hopefully it should explain the details.

Btw I'm working on a v2 which offers the same functionality but with a slightly different implementation.
