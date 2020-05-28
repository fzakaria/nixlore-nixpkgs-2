From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Calculate sha256 on the fly on dockerTools.buildLayeredImage
Date: Thu, 28 May 2020 09:41:42 +0000
Message-ID: <89075.c635235299@nixpkgs.nixlore.dev>
In-Reply-To: <89075@nixpkgs.nixlore.dev>
References: <89075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89075#issuecomment-635235299
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built and loaded it 6 times and I can't reproduce locally:
```
nix-build  -A dockerTools.examples.layered-image ; docker load -i ./result
```
(I ran the gc before each attempt)

Would you be able to keep a copy of each produced image in order to compare them? You could first try to run sha256 on each produced image to see if they are equal. If not, you could then use diffoscope to identity the differences (it know how to unpack Docker images).
