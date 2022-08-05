From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ipfshttpclient is broken on master
Date: Fri, 05 Aug 2022 20:30:57 +0000
Message-ID: <185294.c1206841332@nixpkgs.nixlore.dev>
In-Reply-To: <185294@nixpkgs.nixlore.dev>
References: <185294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185294#issuecomment-1206841332
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is because `ipfshttpclient` hasn't seen any development in over a year and the latest officially supported IPFS version as stated by the [README](https://github.com/ipfs-shipyard/py-ipfs-http-client) is go-ipfs v0.8.0. As IPFS received more and more updates, more and more stuff in `ipfshttpclient` broke. At first I worked around these issues by skipping some tests (see https://github.com/NixOS/nixpkgs/pull/150072) but now I am not even sure if the basic functionality still works with the latest version of go-ipfs (now officially named kubo but not yet in Nixpkgs).
The best course of action would probably be to just mark this package as broken and hope for some future upstream fixes.
