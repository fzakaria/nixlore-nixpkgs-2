From: "tyler274" <tyler274@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncoid: unable to destroy snapshots
Date: Fri, 17 Feb 2023 02:13:32 +0000
Message-ID: <216614.c1433999352@nixpkgs.nixlore.dev>
In-Reply-To: <216614@nixpkgs.nixlore.dev>
References: <216614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216614#issuecomment-1433999352
X-GitHub-Login: tyler274
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try setting the `services.syncoid.localTargetAllow` as I did. I should have been more descriptive in my notes on this issue for my own benefit too. I think the issue was that the snapshots are technically a target rather than a source to syncoid. The defaults for that are 
```
[
  "change-key"
  "compression"
  "create"
  "mount"
  "mountpoint"
  "receive"
  "rollback"
]
```

I grabbed the permissions from [this section of the documentation](https://github.com/jimsalterjrs/sanoid/wiki/Syncoid#running-without-root) and made some guesses at the time.

I had also run into some missing dependencies that I needed to make sure were available. Point being this package needs some love in more ways than one. 
```
    pv
    mbuffer
    lzop
    zstd
```
