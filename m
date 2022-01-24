From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchpatch: improve error message when sha256 isnt set
Date: Mon, 24 Jan 2022 18:10:15 +0000
Message-ID: <156561.c1020393067@nixpkgs.nixlore.dev>
In-Reply-To: <156561@nixpkgs.nixlore.dev>
References: <156561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156561#issuecomment-1020393067
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to suggest the hash of the raw patch before `fetchpatch` preprocessing, which is inappropriate in non-trivial cases.

For instance, try
```nix
fetchpatch {
url = "https://dwm.suckless.org/patches/cyclelayouts/dwm-cyclelayouts-20180524-6.2.diff";
#sha256 = "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
}
```
with and without the sha256 line.
with an empty sha256 it recommends `mKidkx6/ffTYaShV4Sf/RLfMJFK5KVgq2fbX6hanWsY=` which is the raw patch (just like `nix-prefetch-url`. with a zero sha256 it recommends `iAoOIrK6knnJ3bdTGovjYiX0zjiyauxXY/6/5vhzB/k=` which is after `fetchpatch` cleanup.
