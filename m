From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow: 2.4.1 -> 2.5.0
Date: Wed, 09 Jun 2021 03:51:09 +0000
Message-ID: <125328.c857350414@nixpkgs.nixlore.dev>
In-Reply-To: <125328@nixpkgs.nixlore.dev>
References: <125328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125328#issuecomment-857350414
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the sha256 hash for the source it seems to pass that problem.

But there's also the patch. The patch file for the `setup.py` is now different and I've updated that.

However I've noticed that TF2.5.0 also requires now `keras-nightly`:

```
     # Use keras-nightly at the moment.
     'keras-nightly ~= 2.5.0.dev',
```

This was not in v2.4.0, and so this is a new dependency that isn't even in Nixpkgs atm.

Also upgrading to v2.5.0 will require also updating all the binary versions too, not just the source derivation.
