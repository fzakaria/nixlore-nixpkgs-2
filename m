From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] go,goBuildModules: bump default go version to 1.18
Date: Mon, 04 Jul 2022 11:48:42 +0000
Message-ID: <179622.c1173724776@nixpkgs.nixlore.dev>
In-Reply-To: <179622@nixpkgs.nixlore.dev>
References: <179622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179622#issuecomment-1173724776
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you checked all `vendorSha256` hashes are reproducible with 1.18?

I checked some and then determined that they won't change after none of my test examples changed.

Edit: Currently double checking with the current rebuilds. If we don't get a hash mismatch then this will be safe.

```bash
wget https://gist.githubusercontent.com/GrahamcOfBorg/41d3704882eceb3aa9de0c53f89bb298/raw/3c7143944161f0653dced2159bb4cd913a23d043/Changed%2520Paths
rg x86_64-linux Changed%20Paths | awk '{print $2}' | rg -v -e ^python310Packages -e ^python39Packages -e ^linuxKernel -e ^linuxPackages | xargs -I{} nix build --rebuild .#{}.go-modules
```


> What are you planning to do about all darwin breakage on x86_64?

I pinged them in the darwin channel 5 days ago, 3 days ago and just now. So far I didn't receive any feedback. The Go 1.18 update is already stalled for a good amount of time and I don't want to make it another project held back by proprietary darwin. Lets wait a few days if someone provides feedback, otherwise I would just move ahead.
