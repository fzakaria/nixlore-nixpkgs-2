From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add response file support when compiling with clang
Date: Sat, 06 Mar 2021 07:08:38 +0000
Message-ID: <112449.c791887416@nixpkgs.nixlore.dev>
In-Reply-To: <112449@nixpkgs.nixlore.dev>
References: <112449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112449#issuecomment-791887416
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah i would rather the condition be macOS or Darwin than Clang too. There's no need to change clang on Linux, and there is a need to change non-clang on Darwin.

As @matthewbauer pointed out, this is sadly not limited to darwin. You can even exceed linux rather generous argument list.

> need to change non-clang on Darwin

non-clang on Darwin? GCC? That ones is almost impossible to fix, because GCC internally expands response files and feeds them expanded to collect2, which in turn will blow up. That's the reason why this is clang guarded.
