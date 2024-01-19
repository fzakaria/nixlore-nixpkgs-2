From: "fastfailures" <fastfailures@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/services/backup/syncoid: add per-command user option
Date: Fri, 19 Jan 2024 15:04:10 +0000
Message-ID: <208121.c1900587756@nixpkgs.nixlore.dev>
In-Reply-To: <208121@nixpkgs.nixlore.dev>
References: <208121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208121#issuecomment-1900587756
X-GitHub-Login: fastfailures
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I would like to ask/request for a test case for this usage
> 
> I would be willing and should be able to do that, I'm just not sure what to test here. Since this is about concurrent sends, it is inherently racy.
> 
>  Without the test, it probably would have worked as well: (I would expect that) ZFS only checks the permissions when starting a send (and maybe at each incremental snapshot in between?). So if both sends start "at the same time", before either finished, then the operation succeeds, even if they don't finish at the same time (and one of them thus removes the permissions for the other).

I think you can reliably replicate the problematic case having nested datasets of different size and a recursive send (I'm bitten by this problem myself...)

E.g.:

- dataset src0 replicated to target0/src0
- dataset src1 replicated to target0/src1

```
src0/child0
src0/child1
src0/child2
src0/child3
src0/child4
src0/child5

src1/child6

target0/src0/child0
target0/src0/child1
target0/src0/child2
target0/src0/child3
target0/src0/child4
target0/src0/child5
target0/src1/child6
```

Both services start at the same time, src0/child0 and src1/child6 are always successfully sent.
Then, depending on the size of child6 (assuming all datasets/snapshots are about the same size), the replication of child1 or child2 and all following fail to start if the src1 service removes the permissions.
