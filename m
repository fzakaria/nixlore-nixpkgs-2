From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate deduplication to reduce storage and transfer
Date: Fri, 23 Jun 2023 21:58:12 +0000
Message-ID: <89380.c1605028571@nixpkgs.nixlore.dev>
In-Reply-To: <89380@nixpkgs.nixlore.dev>
References: <89380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89380#issuecomment-1605028571
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did the same test as in https://github.com/NixOS/nixpkgs/issues/89380#issuecomment-1575550831 with [Attic](https://github.com/zhaofengli/attic):

# `chromium` in NixOS 22.11

## `attic` deduplication

I used `attic 0.1.0 (release)`, and configured `~/.config/attic/server.toml` to have compression `type = "none"` instead of the default zstd, so that it is comparable with the other benchmarks.

```sh
# Follow https://docs.attic.rs to set up a local attic server
attic cache create niklas-attic-test

for STORE_PATH in $(tac chromium-nixos-22.11-store-paths.txt); do echo "$STORE_PATH" | grep -oP '/nix/store/.*-chromium-unwrapped-\K.*' | tr '\n' ' ' && attic push niklas-attic-test --ignore-upstream-cache-filter --no-closure "$STORE_PATH" && du --summarize --bytes /root/.local/share/attic/storage | awk '{print $1}'; done
```

Output (manually partitioned into my counting output, and Attic's own information):

```
107.0.5304.110 441289856
107.0.5304.121 690218042
108.0.5359.71 1128498612
108.0.5359.94 1383074540
108.0.5359.98 1638851697
108.0.5359.98 1662627756
108.0.5359.124 1942823675
108.0.5359.124 2197970188
109.0.5414.74 2637505216
109.0.5414.74 2828837217
109.0.5414.119 3109001447
110.0.5481.77 3558650217
110.0.5481.77 3559329457
110.0.5481.100 3822488974
110.0.5481.177 4098408851
110.0.5481.177 4099088173
110.0.5481.177 4122128801
111.0.5563.64 4567938198
111.0.5563.64 4590126966
111.0.5563.110 4865767564
111.0.5563.146 5122600229
111.0.5563.146 5144889457
112.0.5615.49 5591444922
112.0.5615.121 5859168704
112.0.5615.121 5883245734
112.0.5615.165 6170293945
113.0.5672.92 6629312579
113.0.5672.92 6653340901
113.0.5672.126 6957538525
113.0.5672.126 6981382165


107.0.5304.110   (33.03 MiB/s, 8.8% deduplicated)
107.0.5304.121   (41.54 MiB/s, 48.6% deduplicated)
108.0.5359.71    (31.40 MiB/s, 11.4% deduplicated)
108.0.5359.94    (40.47 MiB/s, 48.5% deduplicated)
108.0.5359.98    (38.97 MiB/s, 48.3% deduplicated)
108.0.5359.98    (61.60 MiB/s, 95.2% deduplicated)
108.0.5359.124   (40.42 MiB/s, 43.4% deduplicated)
108.0.5359.124   (41.83 MiB/s, 48.4% deduplicated)
109.0.5414.74    (32.04 MiB/s, 12.0% deduplicated)
109.0.5414.74    (44.61 MiB/s, 61.7% deduplicated)
109.0.5414.119   (38.26 MiB/s, 43.9% deduplicated)
110.0.5481.77    (32.41 MiB/s, 10.1% deduplicated)
110.0.5481.77    (71.22 MiB/s, 99.9% deduplicated)
110.0.5481.100   (41.75 MiB/s, 47.4% deduplicated)
110.0.5481.177   (40.16 MiB/s, 44.9% deduplicated)
110.0.5481.177   (65.85 MiB/s, 99.9% deduplicated)
110.0.5481.177   (62.85 MiB/s, 95.4% deduplicated)
111.0.5563.64    (32.72 MiB/s, 11.6% deduplicated)
111.0.5563.64    (64.05 MiB/s, 95.6% deduplicated)
111.0.5563.110   (39.95 MiB/s, 45.3% deduplicated)
111.0.5563.146   (41.69 MiB/s, 49.1% deduplicated)
111.0.5563.146   (68.72 MiB/s, 95.6% deduplicated)
112.0.5615.49    (33.32 MiB/s, 12.3% deduplicated)
112.0.5615.121   (41.98 MiB/s, 47.4% deduplicated)
112.0.5615.121   (63.99 MiB/s, 95.3% deduplicated)
112.0.5615.165   (39.84 MiB/s, 43.6% deduplicated)
113.0.5672.92    (34.99 MiB/s, 12.1% deduplicated)
113.0.5672.92    (67.90 MiB/s, 95.4% deduplicated)
113.0.5672.126   (42.18 MiB/s, 41.7% deduplicated)
113.0.5672.126   (68.86 MiB/s, 95.4% deduplicated)
```

Counting files in the deduplication repository:

```
# find ~/.local/share/attic/storage -type f | wc -l
99845
```

Summarising:

Thus deduplication is approximately **2.14x** across these versions, at ~40 MB/s.

---

Redoing the same benchmark without `--no-closure`, I get a similar reduction of factor of 2.19x:

```
# du -sh --total $(nix-store -qR $(cat chromium-nixos-22.11-store-paths.txt)) | tail -n1
18G	total

# du -sh ~/.local/share/attic/storage                                              
8.2G	/root/.local/share/attic/storage
```

---

I found this bug while testing Attic this way: https://github.com/zhaofengli/attic/issues/61
