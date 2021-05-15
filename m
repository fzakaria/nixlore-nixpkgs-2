From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sat, 15 May 2021 12:12:37 +0000
Message-ID: <122068.c841648641@nixpkgs.nixlore.dev>
In-Reply-To: <122068@nixpkgs.nixlore.dev>
References: <122068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122068#issuecomment-841648641
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, there are two solutions:

1. Update the patch and revert the new installation destination
2. Update the clang wrapper for `llvmPackages*.stdenv` to link in the files from `$dev/include` as well.

The latter is a bit of a band aid solution (and somewhat ugly), but less invasive as we wouldn't have to rebuild `compiler-rt` and face potential breakage. The former solution seems like possibly the more correct one, but I can't really judge that.

Not sure what we should immediately do for staging-next, any opinions?
