From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update libjxl dependencies, fix static compilation
Date: Thu, 30 Jun 2022 23:17:01 +0000
Message-ID: <179102.c1171763597@nixpkgs.nixlore.dev>
In-Reply-To: <179102@nixpkgs.nixlore.dev>
References: <179102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179102#issuecomment-1171763597
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The most objectionable thing here is probably removing `gperftools` in libjxl when statically compiling but it seems to work tm

I was able to get `pkgsStatic.gperftools` to build by removing the `libunwind` dependency, as is already done for ARM platforms.  That should allow `libjxl` to have its `gperftools` dependency even when building statically.
