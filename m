From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `tor-browser-bundle-bin`: error: hash mismatch in Russia
Date: Mon, 27 Dec 2021 23:34:44 +0000
Message-ID: <152281.c1001799623@nixpkgs.nixlore.dev>
In-Reply-To: <152281@nixpkgs.nixlore.dev>
References: <152281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152281#issuecomment-1001799623
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For visibility and traction I suggest opening a new issue to address malicious redirects in `fetchurl`.

Note, however, that it's fairly common to *rely* on the hashes for security [^1], so it's possible that this will result in a wontfix. (I'm not arguing either way, just saying).

[^1]: The cURL based fetcher should check the cert *if* a ca bundle is available, but otherwise will happily ignore cert failures, whereas I believe the builtin `fetchurl` unconditionally ignores TLS checks.
