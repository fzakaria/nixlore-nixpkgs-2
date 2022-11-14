From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to build behind SSL proxy
Date: Mon, 14 Nov 2022 14:43:57 +0000
Message-ID: <201189.c1313864705@nixpkgs.nixlore.dev>
In-Reply-To: <201189@nixpkgs.nixlore.dev>
References: <201189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201189#issuecomment-1313864705
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, indeed, you're using `nixpkgs`'s `fetchgit` 🤦‍♂️. That `NIX_SSL_CERT_FILE` environment variable probably only concerns the fetches that Nix itself is doing. But in your case, the fetch is done within a derivation defined in Nixpkgs. That's mostly out of my knowledge then, but looking at the code, it looks like `fetchgit` is picking-up the `NIX_GIT_SSL_CAINFO` environment variable.

I'm moving your issue to https://github.com/NixOS/nixpkgs as it's more likely to get a proper answer there if that doesn't work.
