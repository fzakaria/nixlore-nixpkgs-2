From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deno no longer working on darwin due to tinycc being broken
Date: Wed, 31 Aug 2022 13:45:48 +0000
Message-ID: <181982.c1232960587@nixpkgs.nixlore.dev>
In-Reply-To: <181982@nixpkgs.nixlore.dev>
References: <181982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181982#issuecomment-1232960587
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, it worked for me in my x86_64-darwin vm but it's always good to get it checked on real hardware. Would be nice to have someone try it on aarch64-darwin

As a note if you want to do a "full" test of the FFI features (the one that requires tcc now)

```
# clone the deno repo somewhere
git clone https://github.com/denoland/deno /tmp/deno
cd /tmp/deno

# copy deno to the correct folder - the tests get upset if the deno binary is not in the right folder so we need to make it and copy it over from our nixpkgs build
mkdir -p ./target/result
cp /location/of/the/nixpkgs/result/bin/deno ./target/result/

# then run the ffi benchmarks
target/release/deno bench --allow-ffi --allow-read --unstable ./test_ffi/tests/bench.js
