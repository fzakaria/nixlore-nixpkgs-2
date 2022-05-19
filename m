From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmodsecurity: remove dependency on valgrind
Date: Thu, 19 May 2022 13:25:54 +0000
Message-ID: <173558.c1131686304@nixpkgs.nixlore.dev>
In-Reply-To: <173558@nixpkgs.nixlore.dev>
References: <173558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173558#issuecomment-1131686304
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why? Valgrind is not currently used as far as I can tell. It certainly doesn't end up in the output closure.

If we ever wanted to run the tests, then it might make sense to do `withValgrind ? lib.meta.availableOn stdenv.hostPlatform valgrind`, but for now it is just unnecessarily increasing the build closure size.
