From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cve-bin-tool: 3.1.2 -> 3.2
Date: Thu, 30 Mar 2023 09:25:42 +0000
Message-ID: <210230.c1489982504@nixpkgs.nixlore.dev>
In-Reply-To: <210230@nixpkgs.nixlore.dev>
References: <210230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210230#issuecomment-1489982504
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> ERROR: Could not find a version that satisfies the requirement packaging<22.0 (from cve-bin-tool) (from versions: none)
> ERROR: No matching distribution found for packaging<22.0
> ```
>
> Well, another `postFetch` is needed.

Heh, it was fine when I tested it (on top of 0c4800d579af4ed98ecc47d464a5e7b0870c4b1f), but indeed it now fails (probably since 32283aa1de03fe3549e7f0c9052ca258d35e2a39). This might need an upstream fix since the packaging dependency was downgraded intentionally there (https://github.com/intel/cve-bin-tool/pull/2436).
