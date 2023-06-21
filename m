From: "pkern" <pkern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: 1.46.6 -> 1.47.0
Date: Wed, 21 Jun 2023 21:23:43 +0000
Message-ID: <229454.c1601698426@nixpkgs.nixlore.dev>
In-Reply-To: <229454@nixpkgs.nixlore.dev>
References: <229454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229454#issuecomment-1601698426
X-GitHub-Login: pkern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it'd be good to queue this up for backporting. It looks like if you create a filesystem on unstable, e2fsck will refuse to check it on stable:

```
[    7.164612] stage-1-init: [Wed Jun 21 21:16:08 UTC 2023] /dev/disk/by-label/nixos has unsupported feature(s): FEATURE_C12
[    7.172009] stage-1-init: [Wed Jun 21 21:16:08 UTC 2023] e2fsck: Get a newer version of e2fsck!
```

And that's blocking boot. To be fair, I used the kexec method to install nixos and that did not use the release branch of my Flake, so there's that.
