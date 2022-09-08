From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: disable static linking for Go packages
Date: Thu, 08 Sep 2022 18:25:47 +0000
Message-ID: <190034.c1241075590@nixpkgs.nixlore.dev>
In-Reply-To: <190034@nixpkgs.nixlore.dev>
References: <190034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190034#issuecomment-1241075590
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've researched the topic of static linking for Go for a while and stumbled upon a plethora of articles and comments that suggest to **not** to use dynamic linking/cgo. Notably [this one](https://dave.cheney.net/tag/cgo). 

I'm now kinda conflicted: on the one hand cgo being enabled is the default way of building a Go package, on the other hand using cgo leads to [a bigger virtual memory footprint](https://stackoverflow.com/questions/54456100/why-does-cgo-enable-make-a-such-impact-on-virtual-memory), [slower speed + larger executable size](https://stackoverflow.com/questions/64531437/why-is-cgo-enabled-1-default#comment114120432_64531740), and in a case of the package which I maintain: a [segfault](https://gist.github.com/azahi/99cacfaedb56e8b38413f894e3485bb1).

From that I came to the conclusion that there's virtually no benefit for dynamic linking, and it in fact could even be harmful in some cases, so I'm closing this PR unless some compelling argument arises in favor of doing this.
