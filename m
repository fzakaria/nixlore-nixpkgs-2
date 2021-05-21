From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] firefox: take LLVM tools from buildStdenv
Date: Fri, 21 May 2021 22:45:12 +0000
Message-ID: <123886.c846297386@nixpkgs.nixlore.dev>
In-Reply-To: <123886@nixpkgs.nixlore.dev>
References: <123886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123886#issuecomment-846297386
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You bring up valid points, but I think this is the lowest-impact change we can make which has the least chance of breaking it in a different way which is what I am looking for in a staging-next PR. I'd say we do the other changes on master next and maybe backport them to 21.05.

Confirmed this fixes the build on `x86_64-linux` at least:

````
$ nix-store -r /nix/store/yy5r4b1xk5v6x4lq3gnvc5ahby5r1wva-firefox-88.0.1.drv
/nix/store/xcxhfncn3rbk2qj7jxcsg3cgz8pzgmbz-firefox-88.0.1
````
