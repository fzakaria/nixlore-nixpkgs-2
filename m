From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate deduplication to reduce storage and transfer
Date: Wed, 03 Jun 2020 12:23:47 +0000
Message-ID: <89380.c638162305@nixpkgs.nixlore.dev>
In-Reply-To: <89380@nixpkgs.nixlore.dev>
References: <89380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89380#issuecomment-638162305
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done some more benchmarking, deduplicating my laptop's current nix store into bup using [this script `nix-store-bup-benchmark.py`](https://gist.github.com/nh2/ed3650ff625f586d6011cbfbd89af7f5):

```
Total disk usage:  62.4 GiB  Apparent size:  58.7 GiB

$ command time python3 nix-store-bup.py
...
920.22user 205.48system 26:37.07elapsed 70%CPU (0avgtext+0avgdata 129068maxresident)k
238341556inputs+34980541outputs (528498major+21083523minor)pagefaults 0swaps

$ du -sh ~/tmp/nix-store-bup-dedup-test-tar
14G	/home/niklas/tmp/nix-store-bup-dedup-test-tar
```

So indeed it looks like that with this approach I can store many NixOS generations at the size of around 1.

I also like that the max memory usage was 128 MB.
