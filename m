From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoPatchelfHook: fix symlink handling
Date: Sun, 15 Jan 2023 16:24:17 +0000
Message-ID: <210908.c1383192569@nixpkgs.nixlore.dev>
In-Reply-To: <210908@nixpkgs.nixlore.dev>
References: <210908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210908#issuecomment-1383192569
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now, improvements would be to either
1. take the latest (most resolved folder) that still _contains_ the lib name.
2. optimize for RPATH size by taking the smallest covering set of all the intermediate resolved RPATH components.
3. even smarter thing ?

Because as-is, this change risks to defeat the the optimization, as most links will be of the form /foo/lib.so.3 and resolved to lib.so.3.0.1.so, and as the names do not match, the optimization will be disabled. So implementing 1) is less overkill than it seems. But :shrug: . At least now the code is correct. Thanks again.
