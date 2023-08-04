From: "leifhelm" <leifhelm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: eliminate build references when cross-compiling
Date: Fri, 04 Aug 2023 15:33:13 +0000
Message-ID: <173952.c1665797657@nixpkgs.nixlore.dev>
In-Reply-To: <173952@nixpkgs.nixlore.dev>
References: <173952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173952#issuecomment-1665797657
X-GitHub-Login: leifhelm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mindavi `buildPackages` is only used to compile `expand-response-params` (in both `bintools-wrapper` and `cc-wrapper`). I implemented it in the derivation. It’s just an if that uses pkgs instead of buildPackages when cross compiling.
With a lot of if statements the big rebuild can be avoided. i.e. Only change stuff when cross-compiling.
Is that neater?
