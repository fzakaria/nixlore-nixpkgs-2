From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixStatic: Fix darwin.
Date: Thu, 17 Aug 2023 05:12:35 +0000
Message-ID: <235990.c1681624861@nixpkgs.nixlore.dev>
In-Reply-To: <235990@nixpkgs.nixlore.dev>
References: <235990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235990#issuecomment-1681624861
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure about how the flake output gets resolved, but if you use the non-flake command it's:

```
$ nix-build -A nixStatic
these 5 paths will be fetched (11.10 MiB download, 38.73 MiB unpacked):
...
/nix/store/rqbcx832rrcr128zjhx0jdgbgcsf22nx-nix-static-aarch64-apple-darwin-2.15.1
$ nix-build -A pkgsStatic.hello
this derivation will be built:
  /nix/store/y2pqixdlp2wpaxyl4ydl9axzz70dkv4l-hello-static-aarch64-apple-darwin-2.12.1.drv
these 24 paths will be fetched (74.34 MiB download, 470.33 MiB unpacked):
...
/nix/store/hmwmirw4f49y6mzwdhz8n13lsayj40c5-hello-static-aarch64-apple-darwin-2.12.1
```

I'm on an `aarch64-darwin` machine, on 100a1550b0e7a64b960c625b656f9229bdef5f87.
