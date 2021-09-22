From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: Add an environment variable for specifying an NSS search path
Date: Wed, 22 Sep 2021 18:58:53 +0000
Message-ID: <111194.c925217583@nixpkgs.nixlore.dev>
In-Reply-To: <111194@nixpkgs.nixlore.dev>
References: <111194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111194#issuecomment-925217583
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, https://github.com/NixOS/nixpkgs/pull/138178#issuecomment-925104467 explains the per-glibc out-hash path very well. I noticed that the new self-reference in libc.so causes issues when building a NixOS VM. I think it could cause issues for bootstrap-tools as well. So I guess we need to either truncate/rot13 the hash to thwart Nix's dependency detection, or nuke the hash in places like this.
