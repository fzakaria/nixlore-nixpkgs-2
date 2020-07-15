From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restructure acme module
Date: Wed, 15 Jul 2020 00:13:58 +0000
Message-ID: <91121.c658473903@nixpkgs.nixlore.dev>
In-Reply-To: <91121@nixpkgs.nixlore.dev>
References: <91121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121#issuecomment-658473903
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests have now been rewritten. I incorporated some practical cert tests utilising openssl, and actually fixed a couple of my own bugs in the process :)

Left to do would be update the docs holistically, in particular adding instructions for complete cert renewal with systemctl clean. Beyond that, I would like feedback on whether I should do the following:
- In tests, drop common/client and common/server (but keep snakeoil-certs.nix). They are only used in the acme testing.
- Merge the dnsserver node into the acme node, thus reducing the number of nodes needed for the test to 3.

I'm opening this PR for review now, since it's in a production ready form and I have made use of it myself already.
