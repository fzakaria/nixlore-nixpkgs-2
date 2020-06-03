From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate deduplication to reduce storage and transfer
Date: Wed, 03 Jun 2020 01:02:27 +0000
Message-ID: <89380.c637893014@nixpkgs.nixlore.dev>
In-Reply-To: <89380@nixpkgs.nixlore.dev>
References: <89380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89380#issuecomment-637893014
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested `bup 0.30` and got **great results, e.g. deduplicating 4 Chromium builds to the size of 1**.

Input data: 4 large `chromium` builds of same and different versions:

```
$ du -sh /nix/store/1a0ai4xgq8b0z6k9qwxsg2y4372kd19g-chromium-unwrapped-80.0.3987.149 /nix/store/8dv9k2h2vwak92ynic387ysmv3i95a82-chromium-unwrapped-81.0.4044.138 /nix/store/8rbmv9cm66xq66k6j7ydbys2kx589h0q-chromium-unwrapped-81.0.4044.138 /nix/store/n05dzhs61x4k82dlzv2m7vz1pnlgfzda-chromium-unwrapped-83.0.4103.61
352M	/nix/store/1a0ai4xgq8b0z6k9qwxsg2y4372kd19g-chromium-unwrapped-80.0.3987.149
352M	/nix/store/8dv9k2h2vwak92ynic387ysmv3i95a82-chromium-unwrapped-81.0.4044.138
352M	/nix/store/8rbmv9cm66xq66k6j7ydbys2kx589h0q-chromium-unwrapped-81.0.4044.138
354M	/nix/store/n05dzhs61x4k82dlzv2m7vz1pnlgfzda-chromium-unwrapped-83.0.4103.61
```

Deduplication with `bup index` + `bup save` (which saves the individual files inside the packages; a bit more overhead for bup because it has more paths to handle):

```sh
$ nix-shell -p bup
$ BUP_DIR=$PWD/tmp/nix-store-bup-dedup-test bup init
$ BUP_DIR=$PWD/tmp/nix-store-bup-dedup-test bup index /nix/store/1a0ai4xgq8b0z6k9qwxsg2y4372kd19g-chromium-unwrapped-80.0.3987.149 /nix/store/8dv9k2h2vwak92ynic387ysmv3i95a82-chromium-unwrapped-81.0.4044.138 /nix/store/8rbmv9cm66xq66k6j7ydbys2kx589h0q-chromium-unwrapped-81.0.4044.138 /nix/store/n05dzhs61x4k82dlzv2m7vz1pnlgfzda-chromium-unwrapped-83.0.4103.61
$ BUP_DIR=$PWD/tmp/nix-store-bup-dedup-test bup save -n chromium /nix/store/1a0ai4xgq8b0z6k9qwxsg2y4372kd19g-chromium-unwrapped-80.0.3987.149 /nix/store/8dv9k2h2vwak92ynic387ysmv3i95a82-chromium-unwrapped-81.0.4044.138 /nix/store/8rbmv9cm66xq66k6j7ydbys2kx589h0q-chromium-unwrapped-81.0.4044.138 /nix/store/n05dzhs61x4k82dlzv2m7vz1pnlgfzda-chromium-unwrapped-83.0.4103.61
$ du -sh $PWD/tmp/nix-store-bup-dedup-test
352M	/home/niklas/tmp/nix-store-bup-dedup-test
```

Deduplication with `tar ... | bup split` (which saves whole packages as `tar`s):

```
$ nix-shell -p bup
$ BUP_DIR=$PWD/tmp/nix-store-bup-dedup-test-tar bup init
$ BUP_DIR=$PWD/tmp/nix-store-bup-dedup-test-tar sh -c 'tar c /nix/store/1a0ai4xgq8b0z6k9qwxsg2y4372kd19g-chromium-unwrapped-80.0.3987.149 /nix/store/8dv9k2h2vwak92ynic387ysmv3i95a82-chromium-unwrapped-81.0.4044.138 /nix/store/8rbmv9cm66xq66k6j7ydbys2kx589h0q-chromium-unwrapped-81.0.4044.138 /nix/store/n05dzhs61x4k82dlzv2m7vz1pnlgfzda-chromium-unwrapped-83.0.4103.61 | bup split -n chromium'
$ du -sh $PWD/tmp/nix-store-bup-dedup-test-tar
356M	/home/niklas/tmp/nix-store-bup-dedup-test-tar
```

This first test suggests that deduplication could be very effective.
