From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Sat, 01 Apr 2023 02:28:01 +0000
Message-ID: <223664.c1492799185@nixpkgs.nixlore.dev>
In-Reply-To: <223664@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#issuecomment-1492799185
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'm still observing the issue with packages that consume the old `.run`-file based `cudatoolkit`. As always, everything happens in a rather intriguing way:
```console
❯ python <<\EOF
∙ import faiss
∙ import zmq
∙ EOF
Traceback (most recent call last):
ImportError: /nix/store/dljgf52wslagfl3qdkd3dpk9a7lakd1g-gcc-11.3.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /nix/store/g426pr0njmk1yinm24wjg0n9vck24ccj-zeromq-4.3.4/lib/libzmq.so.5)
❯ # Next, note gcc-12.2.0-lib/lib at the end:
❯ patchelf --print-rpath /nix/store/sjwavzbgxrnsfz7pq9ip6a4sg26913la-python3-3.10.10-env/lib/python3.10/site-packages/faiss/_swigfaiss.so
...:/nix/store/dljgf52wslagfl3qdkd3dpk9a7lakd1g-gcc-11.3.0-lib/lib:...:/nix/store/q9q3vyvh62w164c5k7j56inkbmg8q1vg-cudatoolkit-11.7.0-lib/lib:...:/nix/store/shasq3azl2298vqkvq5mc7vivdqp3yrj-gcc-12.2.0-lib/lib
❯ ldd /nix/store/sjwavzbgxrnsfz7pq9ip6a4sg26913la-python3-3.10.10-env/lib/python3.10/site-packages/faiss/_swigfaiss.so
...
        libstdc++.so.6 => /nix/store/dljgf52wslagfl3qdkd3dpk9a7lakd1g-gcc-11.3.0-lib/lib/libstdc++.so.6 (0x00007f193c000000)
...
```
I know that gcc11's libstdc++ must have leaked through cudatoolkit, because it's the only path I observe in:
```console
❯ nix-tree --derivation $(nix eval -f with-my-cuda.nix faiss.outPath --raw)
```
