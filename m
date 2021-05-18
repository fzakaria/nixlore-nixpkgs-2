From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLVM output reorganization makes bfd unable to find LLVMGold.so
Date: Tue, 18 May 2021 15:48:12 +0000
Message-ID: <123361.c843285348@nixpkgs.nixlore.dev>
In-Reply-To: <123361@nixpkgs.nixlore.dev>
References: <123361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123361#issuecomment-843285348
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This fix looks good to me. I suppose this is less a regression from the patch than me being over eager changing `$out` to `$lib`, because if upstream had all the right logic we wouldn't need the symlink in the first place.

Yeah that's right. My current ambition is actually to patch the path in clang because it is really easy and doesn't require us to have a lib directory in `$out` and `$lib` and we can get rid of the symlink completely. Currently waiting for the 8 clang builds to finish.
