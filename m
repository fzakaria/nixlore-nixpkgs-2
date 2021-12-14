From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: reenable jemalloc
Date: Tue, 14 Dec 2021 18:26:37 +0000
Message-ID: <150739.c993860362@nixpkgs.nixlore.dev>
In-Reply-To: <150739@nixpkgs.nixlore.dev>
References: <150739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150739#issuecomment-993860362
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Either #148107 or #146817 is needed to fix the crash. The clang patch is better if you believe (as I do) that assuming 16-byte alignment for 8-byte allocations is wrong. The jemalloc fix is more localized; it would still lead to some memory savings (due to avoiding fragmentation) but would still waste memory compared to applying the clang patch.

The only reason I mention this is that the jemalloc fix could be a stopgap if one is desired before clang gets patched.
