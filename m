From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.ninja-python: replace with a stub implementation
Date: Fri, 04 Aug 2023 04:42:44 +0000
Message-ID: <246963.c1664959430@nixpkgs.nixlore.dev>
In-Reply-To: <246963@nixpkgs.nixlore.dev>
References: <246963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246963#issuecomment-1664959430
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I figured out how to do this properly. We don't need to propagate the original tool in the PATH. We only need to:

1. Define entry points that call into the stubs which wrap the tools. I didn't realize initially that this was how it worked.
2. Inherit the setup hooks from the parent package.
