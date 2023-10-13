From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tor-browser: 12.5.6 -> 13.0
Date: Fri, 13 Oct 2023 08:16:16 +0000
Message-ID: <256934.r1675958892@nixpkgs.nixlore.dev>
In-Reply-To: <256934@nixpkgs.nixlore.dev>
References: <256934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256934#pullrequestreview-1675958892
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We may remove a workaround that is still in place for cleaning up a directory, see https://github.com/NixOS/nixpkgs/blob/808279954b08bb08e419e0ef3b78f2f51d36d3ca/pkgs/applications/networking/browsers/tor-browser/default.nix#L338-L340
This seems to be not necessary any more. I removed it locally and restarted Tor Browser several times and it never failed to connect with the socket (the directory in the `network.proxy.socks` about:config option is simply incremented each time). The upstream blog post on the release also mentions that the "red screen of death" has been removed and internals reworked.

The workaround was introduced due to seeing the red screen of death after Tor Browser is restarted, see https://github.com/NixOS/nixpkgs/pull/205463#issuecomment-1436064480.
