From: "adamlwgriffiths" <adamlwgriffiths@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: init at 3.5.0
Date: Wed, 03 Mar 2021 08:30:12 +0000
Message-ID: <98030.c789535986@nixpkgs.nixlore.dev>
In-Reply-To: <98030@nixpkgs.nixlore.dev>
References: <98030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98030#issuecomment-789535986
X-GitHub-Login: adamlwgriffiths
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know you edited your comment to remove the request to add the patch, but I went a long anyway (why else do anything eh?).
I'm having trouble though, and I can't seem to break through what's wrong.

I've added the following section
```
  patches = [
    (fetchpatch {
      # fixes examples not compiling in 3.5.0
      url = "https://patch-diff.githubusercontent.com/raw/raysan5/raylib/pull/1470.patch";
      sha256 = "be4d519ec2ac93bb6e7b18a50447a0900dc105182496deec69c3a2469b43ad53";
    })
  ];
```

But now I get the following error:

```hash mismatch in fixed-output derivation '/nix/store/c2vnjrkabkz2wasqzr7nfsf0k9z2a0nm-1470.patch':
  wanted: sha256:0lxd8fdld8n3d7ndx5i4302w23chl13h998qgdpbp4xcqag52kdy
  got:    sha256:1ff5l839wl8dxwrs2bwky7kqa8kk9qmsflg31sk5vbil68dzbzg0
error: build of '/nix/store/d93f74mbshikx2chdx3zffnfhyr5ni9p-source.drv', '/nix/store/n9l2mk70cfl030b08dylb94483y9jxy7-1470.patch.drv' failed
```

It seems thats the resulting hash of the patched source and derivation file, as changing the derivation also changes the hash.
But I can't find any examples in nixpkgs or any documentation online that talks about this being a problem.
The hash for raylib hasn't changed, and the hash for the patch should be valid.
```
$ wget https://patch-diff.githubusercontent.com/raw/raysan5/raylib/pull/1470.patch
$ sha256sum 1470.patch 
be4d519ec2ac93bb6e7b18a50447a0900dc105182496deec69c3a2469b43ad53  1470.patch
```

Setting the patch's hash to another value still causes the same issue. I get a different "wanted" hash, but the same "got" hash.
Confused.
