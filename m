From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Allow to (un)define _FORTIFY_SOURCE to make ASan works.
Date: Fri, 30 Sep 2022 23:58:49 +0000
Message-ID: <191192.c1264137865@nixpkgs.nixlore.dev>
In-Reply-To: <191192@nixpkgs.nixlore.dev>
References: <191192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191192#issuecomment-1264137865
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That looks odd. `-U_FORTIFY_SOURCE` should have the final effect in that flag sequence. Might be a wrapper bug (or a `clang` driver bug?). Do you have a small derivation example that illustrates the bug? I wonder where `#define _FORTIFY_SOURCE 0` comes from. Perhaps it would benefit from `#ifdef _FORTIFY_SOURCE\n#undef _FORTIFY_SOURCE\n#endif` equivalent.
