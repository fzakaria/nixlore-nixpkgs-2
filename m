From: "clushie" <clushie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zstd is pulling gcc as a runtime dependency causing curl package to be bigger than needed
Date: Thu, 04 May 2023 15:31:54 +0000
Message-ID: <229921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229921
X-GitHub-Login: clushie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When building a docker image that contains the `curl` package I've noticed that `gcc` ends up in my `/nix/store` of the image.

When I switch to `curlMinimal` it resolves the problem, difference is that `zstd` isn't part. 

### Steps To Reproduce
Steps to reproduce the behavior:
1. build a docker image with just zstd 
3. look into the image with `dive`
4. `nix run nixpkgs#dive -- nixery.dev/zstd`
5. or also just look at `nix run nixpkgs#nix-tree -- /nix/store/w10in9diaqrcqqxi5lg20n3q2jfpk6pq-zstd-1.5.2`

### Screenshot
Comparing (from left to right)

* `docker run -it --rm nixery.dev/curl/ncdu ncdu /nix/store`
* `docker run -it --rm nixery.dev/zstd/ncdu ncdu /nix/store`
* `docker run -it --rm nixery.dev/curlminimal/ncdu ncdu /nix/store`

![image](https://user-images.githubusercontent.com/47661139/236256072-f3019b0c-17d1-435a-a140-69e4e60b0b1b.png)


### Expected behavior
I think no gcc would make sense, unless I overlook something

### Notify maintainers
@orivej @orivej-nixos

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229921
