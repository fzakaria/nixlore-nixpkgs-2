From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.tensorflow: 2.4.2 -> 2.6.0
Date: Wed, 08 Sep 2021 07:55:37 +0000
Message-ID: <137069.c915006672@nixpkgs.nixlore.dev>
In-Reply-To: <137069@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069#issuecomment-915006672
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that `gast ~= 0.4` requirement cannot be safely relaxed to `gast >= 0.4` as I discovered while [packaging dm-sonnet](https://github.com/NixOS/nixpkgs/pull/137079). Therefore I packaged both gast_0_4 and gast_0_5 in 44b4708, with the gast alias pointing to `gast_0_5` for backwards compatibility.

On another note, I'm thoroughly stumped as to why CI is failing with the following error,
```
...
checking Nixpkgs on aarch64-darwin
error: undefined variable 'flatbuffers_2' at /nix/store/qyciq1vg1yzk2l8gc117b5yp6v1ly3p5-source/pkgs/top-level/python-packages.nix:2704:17
```
It builds without issue for me locally, and I cannot find any flaw with the changes made to `python-packages.nix`. Does anyone have any ideas?
