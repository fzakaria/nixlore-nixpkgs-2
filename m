From: "lbpdt" <lbpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildLayeredImage: support fromImage
Date: Sun, 21 Mar 2021 21:25:08 +0000
Message-ID: <115857.c803662544@nixpkgs.nixlore.dev>
In-Reply-To: <115857@nixpkgs.nixlore.dev>
References: <115857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115857#issuecomment-803662544
X-GitHub-Login: lbpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just pushed a commit that stops extracting `fromImage` to disk. The performance was better and the code looks even simpler, so it addresses @utdemir's request without adding complexity.

I ended up loading the entire image in memory instead of streaming it, so a single pass is needed. Requiring enough RAM to fit the base image feels like an acceptable requirement to me. This is always something that can be optimized in a follow-up PR if it is a blocker.

Results from a quick benchmark, streaming an image with no contents and a `fromImage` of 571MB:

**Before**
```
$ python3 -m timeit -- "import os; os.system('python3 pkgs/build-support/docker/stream_layered_image.py ./conf-test.json &>/dev/null')"
1 loop, best of 5: 1.04 sec per loop
```

**After**
```
$ python3 -m timeit -- "import os; os.system('python3 pkgs/build-support/docker/stream_layered_image.py ./conf-test.json &>/dev/null')"
1 loop, best of 5: 644 msec per loop
```
