From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Sat, 26 Nov 2022 09:56:47 +0000
Message-ID: <201859.c1328016854@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1328016854
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Did you see the advisory of CVE-2020-27619? It's about calling `eval()` on HTTP content in the CPython test suite, so it's very much not *irrelevant*, even if the build is sandboxed and Nix was designed considering this attack scenario (which I'm not sure it was).

Nix was not designed to contain this _scenario_, it was designed to contain this class of issues — change in behaviour of remote machines breaking or meaningfully changing a build despite all the sources having been fetched already. HTTP request would fail, which forces the package not to run such a test.
