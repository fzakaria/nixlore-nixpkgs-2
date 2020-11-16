From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: 0.34 -> 0.35
Date: Mon, 16 Nov 2020 23:13:12 +0000
Message-ID: <90038.c728386223@nixpkgs.nixlore.dev>
In-Reply-To: <90038@nixpkgs.nixlore.dev>
References: <90038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90038#issuecomment-728386223
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, trying to compile this with 0.34 fails because of changes to the doc generator... we probably have to write the buildPhase manually now to make it compile Crystal first and then use the compiled version to generate the docs.

I encountered this issue but decided to patch the makefile to mark the requirement to build the docs:

```
          # Add dependency of crystal to docs to avoid issue on flag changes between releases
          # https://github.com/crystal-lang/crystal/pull/8792#issuecomment-614004782
          substituteInPlace Makefile \
            --replace 'docs: ## Generate standard library documentation' 'docs: crystal ## Generate standard library documentation'
```
