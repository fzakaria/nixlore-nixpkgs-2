From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Except from https://tip.golang.org/doc/go1.17
Date: Sat, 29 Jan 2022 04:08:18 +0000
Message-ID: <144667.c1024828074@nixpkgs.nixlore.dev>
In-Reply-To: <144667@nixpkgs.nixlore.dev>
References: <144667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144667#issuecomment-1024828074
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How many hashes do you want them batched to? 10 hash updates per PR, 100? 

20 or less per PR would make merges simple as we can let `ofborg` test it. 

> everything with a null vendorSha, everything which doesn't have a changed vendorSha

Unless the `vendorSha` needs to be updated or it's broken on 1.17 I'm leaving these for the final PR when the default is changed.

Also anything that causes more than a few rebuilds is probably easier left for the final PR as well.

I'm not planning to fixing every `vendorSha` first before the final PR when the default gets changed but if we can get it down to 50-100 hashes it'll make it easier to test and also avoid conflicts with other PRs.
