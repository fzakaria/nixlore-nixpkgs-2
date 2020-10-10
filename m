From: "mfarrugi" <mfarrugi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: Fix bazel query and provide a default java toolchain
Date: Sat, 10 Oct 2020 15:13:02 +0000
Message-ID: <98611.c706564342@nixpkgs.nixlore.dev>
In-Reply-To: <98611@nixpkgs.nixlore.dev>
References: <98611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98611#issuecomment-706564342
X-GitHub-Login: mfarrugi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you use bazel with internet access, it will download the other platforms' java_tools to resolve the query. Given that nix is doing the fetching, I think this makes sense. The cost to this fix is downloading two extra .zip files that total ~100mb.

I can see the argument that a person shouldn't be using `bazel query` over `bazel cquery`, but I see no plans to remove the former and as long as it's there it should work out of the box.

Separately, any thoughts on the `--host_javabase` change? This seems strictly better for users.
