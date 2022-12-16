From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs-14_x ships with broken node-gyp on darwin
Date: Fri, 16 Dec 2022 15:05:32 +0000
Message-ID: <206231.c1355024944@nixpkgs.nixlore.dev>
In-Reply-To: <206231@nixpkgs.nixlore.dev>
References: <206231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206231#issuecomment-1355024944
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was supposed to be working on Node 14 after bbfc913c6aadc9f792f94340216012ac7b1587b2 and the patch is definitely still making it to the output of the `nodejs-14_x.x86_64-darwin` build on Hydra, but it looks like that patch never overrode the call to `CLTVersion` in `xcode_emulation.py` and that's what's producing the errors in the above log

So it is possible that it just never worked or node2nix did something to work around that (making `nodePackages` unaffected). I suppose the patch could be adjusted to also avoid calling `CLTVersion` and set a static version, like the newer patch does
