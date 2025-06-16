From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building static-linux-musl binary with clang: gcc_eh library not found
Date: Mon, 16 Jun 2025 21:30:43 +0000
Message-ID: <177129.c2978213141@nixpkgs.nixlore.dev>
In-Reply-To: <177129@nixpkgs.nixlore.dev>
References: <177129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177129#issuecomment-2978213141
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how clang should be fixed; how can it tell which library should be requested for link if that depends on how gcc was compiled?

In case anyone wants to weigh in: I'm thinking that we could provide an empty libgcc_eh in `llvmPackages.libunwind` to provide compatibility here, there is a `doFakeLibgcc` used for shared libraries in https://github.com/NixOS/nixpkgs/pull/417354 - but I don't fully understand the history or context here.
