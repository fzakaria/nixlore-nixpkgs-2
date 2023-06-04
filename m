From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate deduplication to reduce storage and transfer
Date: Sun, 04 Jun 2023 12:27:45 +0000
Message-ID: <89380.c1575550831@nixpkgs.nixlore.dev>
In-Reply-To: <89380@nixpkgs.nixlore.dev>
References: <89380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89380#issuecomment-1575550831
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more measurements I did with `bup` and `bupstash` across Chromium versions in NixOS 22.11 and NixOS unstable.

Jump to `Summary` at the end of this post to skip over the approach details.

# `chromium` in NixOS 22.11

Hydra for package `chromium`, `x86_64-linux`, https://hydra.nixos.org/job/nixos/release-22.11/nixpkgs.chromium.x86_64-linux/all
```
EVAL        FINISHED AT PACKAGE NAME              UNWRAPPED STORE PATH
221320506   2023-05-24  chromium-113.0.5672.126   /nix/store/1kpj76401m3fp9hjmjjy9pr7gcwfn354-chromium-unwrapped-113.0.5672.126
220907185   2023-05-23  chromium-113.0.5672.126   /nix/store/zwkx9a47kyrsi8i6wcq76aghzaj383db-chromium-unwrapped-113.0.5672.126
220090267   2023-05-15  chromium-113.0.5672.92    /nix/store/9vcxzj2s4crijsjjagqq5msrlxfjvhyz-chromium-unwrapped-113.0.5672.92
219663965   2023-05-13  chromium-113.0.5672.92    /nix/store/cxi1is71zvdzsz0czswi4xk7yjs0k7jv-chromium-unwrapped-113.0.5672.92
217001551   2023-04-22  chromium-112.0.5615.165   /nix/store/y2l3pcxx34fdx1fc0a2wiiz7w59pfp8a-chromium-unwrapped-112.0.5615.165
216435731   2023-04-18  chromium-112.0.5615.121   /nix/store/45wxpdpfcnm8snk10j1dcjzgr5yacdiy-chromium-unwrapped-112.0.5615.121
216336158   2023-04-16  chromium-112.0.5615.121   /nix/store/rwzqyzvywnidja9p1y2clgpwsj9jy45p-chromium-unwrapped-112.0.5615.121
215397899   2023-04-09  chromium-112.0.5615.49    /nix/store/b6nnz0jbcr6ssvfw4104bv0jri4pxs5g-chromium-unwrapped-112.0.5615.49
214664244   2023-04-03  chromium-111.0.5563.146   /nix/store/x47zjqfkskvdypwfsfii6fvlm1f2m95c-chromium-unwrapped-111.0.5563.146
214619570   2023-04-01  chromium-111.0.5563.146   /nix/store/dmn7valpzl824icqvm79cqqs9s0x97s2-chromium-unwrapped-111.0.5563.146
213593038   2023-03-24  chromium-111.0.5563.110   /nix/store/3gpnym3j1aiys0isd6vqvzhr7fg87bv5-chromium-unwrapped-111.0.5563.110
212071067   2023-03-12  chromium-111.0.5563.64    /nix/store/6h94l4a3xlm9jxfpjq762kxchijjj1h0-chromium-unwrapped-111.0.5563.64
211810299   2023-03-09  chromium-111.0.5563.64    /nix/store/58d7rc14xvswi44cmjrabmqs4v12sq1g-chromium-unwrapped-111.0.5563.64
211097888   2023-03-01  chromium-110.0.5481.177   /nix/store/b892d7p3avmmzj1nvm7cx8yq7akphara-chromium-unwrapped-110.0.5481.177
210870862   2023-02-27  chromium-110.0.5481.177   /nix/store/nvgyqqgaba3rp4bfxm5z0i75ma3cajpi-chromium-unwrapped-110.0.5481.177
210527728   2023-02-26  chromium-110.0.5481.177   /nix/store/m1kf457zpvrq4pnl2ys5d3r5wwy5qg4l-chromium-unwrapped-110.0.5481.177
209904431   2023-02-18  chromium-110.0.5481.100   /nix/store/h06w44dvd25g348m4ms6bw1zirnsga5n-chromium-unwrapped-110.0.5481.100
208849960   2023-02-11  chromium-110.0.5481.77    /nix/store/75zb0sjwc8j3grfdmxflwr6l844ksls5-chromium-unwrapped-110.0.5481.77
208592085   2023-02-09  chromium-110.0.5481.77    /nix/store/aqn31m10a6m2p0jgp1acl73hd4rxhzsj-chromium-unwrapped-110.0.5481.77
207332131   2023-01-30  chromium-109.0.5414.119   /nix/store/hwyv8azq2lx3lhlr10r43gm50qv3dkl6-chromium-unwrapped-109.0.5414.119
206498037   2023-01-23  chromium-109.0.5414.74    /nix/store/5rxbmxbsj7pbp5l3fcnkf84a9gfxidc6-chromium-unwrapped-109.0.5414.74
205781964   2023-01-16  chromium-109.0.5414.74    /nix/store/2fh20imsydcz5sla4nkvajnbcp0qgxvy-chromium-unwrapped-109.0.5414.74
203518943   2022-12-31  chromium-108.0.5359.124   /nix/store/71spchrw7nrpqhkgmpx0vl4jsi8zrzii-chromium-unwrapped-108.0.5359.124
202409897   2022-12-18  chromium-108.0.5359.124   /nix/store/y6gd2vahn7nm7jwlsyl7j26p7a88djcv-chromium-unwrapped-108.0.5359.124
201572441   2022-12-10  chromium-108.0.5359.98    /nix/store/620lqprbzy4pgd2x4zkg7n19rfd59ap7-chromium-unwrapped-108.0.5359.98
201141066   2022-12-09  chromium-108.0.5359.98    /nix/store/nq2g91pahhdvyw99kb18s9dh3csqg9my-chromium-unwrapped-108.0.5359.98
200758732   2022-12-05  chromium-108.0.5359.94    /nix/store/b2zqw6dmhryxzrdpgwa1a7v7mm03np2y-chromium-unwrapped-108.0.5359.94
200433324   2022-12-02  chromium-108.0.5359.71    /nix/store/xw3wm8p39dgws9falgwyhis5y3gpgx9w-chromium-unwrapped-108.0.5359.71
200014230   2022-11-26  chromium-107.0.5304.121   /nix/store/ljd6dfjmf6xryiki5vvywvf8kipc1j95-chromium-unwrapped-107.0.5304.121
199646451   2022-11-22  chromium-107.0.5304.110   /nix/store/lxg2x13cc4729sjicwqyjlf81a4wg1bq-chromium-unwrapped-107.0.5304.110
```
## Downloading data

`UNWRAPPED STORE PATH` obtained via:
```sh
for EVAL in 221320506 220907185 220090267 219663965 217001551 216435731 216336158 215397899 214664244 214619570 213593038 212071067 211810299 211097888 210870862 210527728 209904431 208849960 208592085 207332131 206498037 205781964 203518943 202409897 201572441 201141066 200758732 200433324 200014230 199646451 ; do curl --silent --show-error "https://hydra.nixos.org/build/${EVAL}" | grep -oP 'nix-env \-i \K/nix/store/[^ ]*' | xargs nix-store -r | xargs nix-store -q --references | grep '\-chromium-unwrapped-' ; done | tee chromium-nixos-22.11-store-paths.txt
```
## Total un-deduplicated size
```sh
du -sh --total $(tac chromium-nixos-22.11-store-paths.txt) | tail -n1
```
```
15G total
```
They are ~500 MB per Chromium store path.

## `bupstash` deduplication
```sh
rm -f test-bupstash.key
bupstash new-key -o test-bupstash.key
export BUPSTASH_KEY="$PWD"/test-bupstash.key
export BUPSTASH_REPOSITORY="$PWD"/bupstash-repo-chromium-nixos-22.11
rm -rf "$BUPSTASH_REPOSITORY"
bupstash init

du -sh "$BUPSTASH_REPOSITORY"  # outputs 36K

for STORE_PATH in $(tac chromium-nixos-22.11-store-paths.txt); do echo "$STORE_PATH" | grep -oP '/nix/store/.*-chromium-unwrapped-\K.*' | tr '\n' ' ' && bupstash put --quiet --compression none --one-file-system --no-send-log --no-stat-caching "$STORE_PATH" >/dev/null && du --summarize --bytes "$BUPSTASH_REPOSITORY" | awk '{print $1}'; done
```
```
107.0.5304.110 484019615
107.0.5304.121 787128379
108.0.5359.71 1270913618
108.0.5359.94 1566248128
108.0.5359.98 1863148860
108.0.5359.98 1924551697
108.0.5359.124 2332125916
108.0.5359.124 2623872398
109.0.5414.74 3114048419
109.0.5414.74 3380817578
109.0.5414.119 3795381874
110.0.5481.77 4295815300
110.0.5481.77 4306718994
110.0.5481.100 4645588323
110.0.5481.177 5063521768
110.0.5481.177 5074423974
110.0.5481.177 5129307511
111.0.5563.64 5631616647
111.0.5563.64 5674969765
111.0.5563.110 6057202716
111.0.5563.146 6375567627
111.0.5563.146 6426129810
112.0.5615.49 6924892667
112.0.5615.121 7241788176
112.0.5615.121 7298936795
112.0.5615.165 7711706129
113.0.5672.92 8221796608
113.0.5672.92 8280717079
113.0.5672.126 8720658522
113.0.5672.126 8789724019
```
Thus deduplication is approximately **1.7x** across these versions.

## `bupstash` after `tar`

This alternative approach with `tar` works worse:
```sh
for STORE_PATH in $(tac chromium-nixos-22.11-store-paths.txt); do echo "$STORE_PATH" | grep -oP '/nix/store/.*-chromium-unwrapped-\K.*' | tr '\n' ' ' && bupstash put --quiet --compression none --one-file-system --no-send-log --no-stat-caching "$(rm -f store_path.tar && tar cf store_path.tar "$STORE_PATH" 2>/dev/null && echo store_path.tar)" >/dev/null && du --summarize --bytes "$BUPSTASH_REPOSITORY" | awk '{print $1}'; done
```
```
107.0.5304.110 484274119
107.0.5304.121 860557763
108.0.5359.71 1351230639
108.0.5359.94 1735229241
108.0.5359.98 2123417809
108.0.5359.98 2276682082
108.0.5359.124 2726578016
108.0.5359.124 3107953806
109.0.5414.74 3602681678
109.0.5414.74 3957494883
109.0.5414.119 4372398817
110.0.5481.77 4873179596
110.0.5481.77 4978873125
110.0.5481.100 5386648173
110.0.5481.177 5814731726
110.0.5481.177 5923743104
110.0.5481.177 6076262963
111.0.5563.64 6578405952
111.0.5563.64 6724111574
111.0.5563.110 7148805173
111.0.5563.146 7532470892
111.0.5563.146 7678883747
112.0.5615.49 8180069455
112.0.5615.121 8583968614
112.0.5615.121 8736801517
112.0.5615.165 9159754102
113.0.5672.92 9671148452
113.0.5672.92 9818311449
113.0.5672.126 10265349354
113.0.5672.126 10411171777
```
## `bup` deduplication
```sh
export BUP_DIR="$PWD"/bup-repo-chromium-nixos-22.11
rm -rf "$BUP_DIR"
bup init

du -sh "$BUP_DIR"  # outputs 116K

for STORE_PATH in $(tac chromium-nixos-22.11-store-paths.txt); do echo "$STORE_PATH" | grep -oP '/nix/store/.*-chromium-unwrapped-\K.*' | tr '\n' ' ' && tar c "$STORE_PATH" 2>/dev/null | bup split -n nix-store-test --compress=0 >/dev/null 2>&1 && du --summarize --bytes "$BUP_DIR" | awk '{print $1}'; done
```
Increase of storage in the repo as store paths are added:
```
chromium_version bytes
107.0.5304.110 441750078
107.0.5304.121 685270380
108.0.5359.71 1095690597
108.0.5359.94 1345403134
108.0.5359.98 1594381397
108.0.5359.98 1620867236
108.0.5359.124 1880086884
108.0.5359.124 2131768355
109.0.5414.74 2541344295
109.0.5414.74 2667260649
109.0.5414.119 2926639615
110.0.5481.77 3352275058
110.0.5481.77 3355630601
110.0.5481.100 3619163466
110.0.5481.177 3872886786
110.0.5481.177 3876287588
110.0.5481.177 3899019390
111.0.5563.64 4328554327
111.0.5563.64 4345452047
111.0.5563.110 4605146981
111.0.5563.146 4854094549
111.0.5563.146 4884327306
112.0.5615.49 5295108347
112.0.5615.121 5557346598
112.0.5615.121 5579700357
112.0.5615.165 5856387829
113.0.5672.92 6281218528
113.0.5672.92 6303201999
113.0.5672.126 6584262667
113.0.5672.126 6617168563
```
Thus deduplication is approximately **2.2x** across these versions.

# `chromium` in nixpkgs `nixos-unstable`

From https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.chromium.x86_64-linux/all

Evals:
```
EVAL        FINISHED AT PACKAGE NAME
220925991   2023-05-22  chromium-113.0.5672.126   
220896099   2023-05-21  chromium-113.0.5672.126   
220590787   2023-05-19  chromium-113.0.5672.92    
219725752   2023-05-14  chromium-113.0.5672.92    
219645873   2023-05-12  chromium-113.0.5672.92    
219455927   2023-05-11  chromium-113.0.5672.63    
218897447   2023-05-07  chromium-113.0.5672.63    
218661888   2023-05-05  chromium-113.0.5672.63    
218627045   2023-05-04  chromium-112.0.5615.165   
218386419   2023-05-02  chromium-112.0.5615.165   
218313404   2023-05-02  chromium-112.0.5615.165   
217852950   2023-04-29  chromium-112.0.5615.165   
217790492   2023-04-28  chromium-112.0.5615.165   
217257833   2023-04-26  chromium-112.0.5615.165   
217239363   2023-04-25  chromium-112.0.5615.165   
217072305   2023-04-22  chromium-112.0.5615.165   
216812497   2023-04-20  chromium-112.0.5615.121   
216137674   2023-04-16  chromium-112.0.5615.121   
216106324   2023-04-15  chromium-112.0.5615.49    
215797576   2023-04-12  chromium-112.0.5615.49    
215431158   2023-04-10  chromium-112.0.5615.49    
215106405   2023-04-06  chromium-112.0.5615.49    
214581493   2023-04-01  chromium-111.0.5563.146   
214545396   2023-03-31  chromium-111.0.5563.110   
214124322   2023-03-27  chromium-111.0.5563.110   
213577676   2023-03-24  chromium-111.0.5563.110   
213111967   2023-03-18  chromium-111.0.5563.64    
212544972   2023-03-15  chromium-111.0.5563.64    
212035533   2023-03-12  chromium-111.0.5563.64    
211902820   2023-03-10  chromium-111.0.5563.64    
211822970   2023-03-09  chromium-111.0.5563.64    
210936569   2023-02-28  chromium-110.0.5481.177   
210638474   2023-02-26  chromium-110.0.5481.177   
210521234   2023-02-25  chromium-110.0.5481.177   
210476660   2023-02-24  chromium-110.0.5481.100   
210244590   2023-02-22  chromium-110.0.5481.100   
210078702   2023-02-20  chromium-110.0.5481.100   
209904775   2023-02-18  chromium-110.0.5481.100   
209096703   2023-02-14  chromium-110.0.5481.77    
208754251   2023-02-11  chromium-110.0.5481.77    
208647055   2023-02-10  chromium-110.0.5481.77    
208212441   2023-02-06  chromium-109.0.5414.119   
208071743   2023-02-04  chromium-109.0.5414.119   
207903681   2023-02-02  chromium-109.0.5414.119   
207629629   2023-02-01  chromium-109.0.5414.119   
207354337   2023-01-30  chromium-109.0.5414.119   
207306398   2023-01-29  chromium-109.0.5414.74    
206741739   2023-01-23  chromium-109.0.5414.74    
206670921   2023-01-22  chromium-109.0.5414.74    
206113784   2023-01-20  chromium-109.0.5414.74    
206057215   2023-01-18  chromium-109.0.5414.74    
205413915   2023-01-15  chromium-109.0.5414.74    
205160811   2023-01-12  chromium-109.0.5414.74    
```
```sh
for EVAL in 220925991 220896099 220590787 219725752 219645873 219455927 218897447 218661888 218627045 218386419 218313404 217852950 217790492 217257833 217239363 217072305 216812497 216137674 216106324 215797576 215431158 215106405 214581493 214545396 214124322 213577676 213111967 212544972 212035533 211902820 211822970 210936569 210638474 210521234 210476660 210244590 210078702 209904775 209096703 208754251 208647055 208212441 208071743 207903681 207629629 207354337 207306398 206741739 206670921 206113784 206057215 205413915 205160811 ; do curl --silent --show-error "https://hydra.nixos.org/build/${EVAL}" | grep -oP 'nix-env \-i \K/nix/store/[^ ]*' | xargs nix-store -r | xargs nix-store -q --references | grep '\-chromium-unwrapped-' ; done | tee chromium-nixos-unstable-store-paths.txt
```
## Total un-deduplicated size
```sh
du -sh --total $(tac chromium-nixos-unstable-store-paths.txt) | tail -n1
```
```
21G total
```
## `bupstash` deduplication
```sh
rm -f test-bupstash.key
bupstash new-key -o test-bupstash.key
export BUPSTASH_KEY="$PWD"/test-bupstash.key
export BUPSTASH_REPOSITORY="$PWD"/bupstash-repo-chromium-nixos-unstable
rm -rf "$BUPSTASH_REPOSITORY"
bupstash init

du -sh "$BUPSTASH_REPOSITORY"  # outputs 36K

for STORE_PATH in $(tac chromium-nixos-unstable-store-paths.txt); do echo "$STORE_PATH" | grep -oP '/nix/store/.*-chromium-unwrapped-\K.*' | tr '\n' ' ' && bupstash put --quiet --compression none --one-file-system --no-send-log --no-stat-caching "$STORE_PATH" >/dev/null && du --summarize --bytes "$BUPSTASH_REPOSITORY" | awk '{print $1}'; done
```
Increase of storage in the repo as store paths are added:
```
chromium_version bytes
109.0.5414.74 498834355
109.0.5414.74 793889744
109.0.5414.74 810197194
109.0.5414.74 810197941
109.0.5414.74 826505459
109.0.5414.74 842816970
109.0.5414.74 842817717
109.0.5414.119 1242706533
109.0.5414.119 1551108167
109.0.5414.119 1573996556
109.0.5414.119 1596885005
109.0.5414.119 1596885754
110.0.5481.77 2095088959
110.0.5481.77 2114778698
110.0.5481.77 2407160262
110.0.5481.100 2733766671
110.0.5481.100 2733767420
110.0.5481.100 2733768169
110.0.5481.100 2753456965
110.0.5481.177 3174455607
110.0.5481.177 3237014950
110.0.5481.177 3256704758
111.0.5563.64 3727127368
111.0.5563.64 3727128115
111.0.5563.64 3740787785
111.0.5563.64 3795220524
111.0.5563.64 3808876041
111.0.5563.110 4174161924
111.0.5563.110 4231314019
111.0.5563.110 4244968313
111.0.5563.146 4551552172
112.0.5615.49 5057055692
112.0.5615.49 5117815988
112.0.5615.49 5460886535
112.0.5615.49 5522069119
112.0.5615.121 5845117339
112.0.5615.121 5909050260
112.0.5615.165 6328833223
112.0.5615.165 6328833972
112.0.5615.165 6394082677
112.0.5615.165 6394083426
112.0.5615.165 6394084175
112.0.5615.165 6463673523
112.0.5615.165 6522845837
112.0.5615.165 6583555994
113.0.5672.63 7066034457
113.0.5672.63 7129787462
113.0.5672.63 7182393244
113.0.5672.92 7490763847
113.0.5672.92 7552217590
113.0.5672.92 7848660925
113.0.5672.126 8253254494
113.0.5672.126 8311722272
```
Thus deduplication is approximately **2.5x** across these versions.

## `bup` deduplication
```sh
export BUP_DIR="$PWD"/bup-repo-chromium-nixos-unstable
rm -rf "$BUP_DIR"
bup init

du -sh "$BUP_DIR"  # outputs 116K

for STORE_PATH in $(tac chromium-nixos-unstable-store-paths.txt); do echo "$STORE_PATH" | grep -oP '/nix/store/.*-chromium-unwrapped-\K.*' | tr '\n' ' ' && tar c "$STORE_PATH" 2>/dev/null | bup split -n nix-store-test --compress=0 >/dev/null 2>&1 && du --summarize --bytes "$BUP_DIR" | awk '{print $1}'; done
```
Increase of storage in the repo as store paths are added:
```
chromium_version bytes
109.0.5414.74 455943866
109.0.5414.74 582077940
109.0.5414.74 584775561
109.0.5414.74 584777304
109.0.5414.74 587507814
109.0.5414.74 590608665
109.0.5414.74 590610408
109.0.5414.119 850115816
109.0.5414.119 1097177582
109.0.5414.119 1101769540
109.0.5414.119 1104163176
109.0.5414.119 1104164919
110.0.5481.77 1529893790
110.0.5481.77 1535993595
110.0.5481.77 1662808451
110.0.5481.100 1919843876
110.0.5481.100 1919845619
110.0.5481.100 1922798743
110.0.5481.100 1924270640
110.0.5481.177 2181484333
110.0.5481.177 2204413085
110.0.5481.177 2211407783
111.0.5563.64 2636385616
111.0.5563.64 2636387359
111.0.5563.64 2639809138
111.0.5563.64 2663030610
111.0.5563.64 2663492618
111.0.5563.110 2925926894
111.0.5563.110 2948201672
111.0.5563.110 2956103696
111.0.5563.146 3205812357
112.0.5615.49 3625869143
112.0.5615.49 3647726425
112.0.5615.49 3929617788
112.0.5615.49 3946711297
112.0.5615.121 4210777747
112.0.5615.121 4232855984
112.0.5615.165 4508268031
112.0.5615.165 4503788801
112.0.5615.165 4526017732
112.0.5615.165 4526019475
112.0.5615.165 4532310719
112.0.5615.165 4548371054
112.0.5615.165 4569679935
112.0.5615.165 4591495585
113.0.5672.63 5029253278
113.0.5672.63 5046697365
113.0.5672.63 5069699810
113.0.5672.92 5331826842
113.0.5672.92 5363390981
113.0.5672.92 5605690143
113.0.5672.126 5886216971
113.0.5672.126 5909759957
```
Thus deduplication is approximately **3.5x** across these versions.

# Summary

A reduction of 3.5x seems quite easily achievable across large store paths like Chromium.

The factor increases the more similar the builds are. Thus `nixos-unstable` has a better factor than `nixos-22.11`; for `staging` it will probably increase even further.

`bupstash` is currently deduplicating less efficiently than `bup`, but in turn runs at 500 MB/s.
