From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] github-runner: switch to `buildDotnetModule`
Date: Sun, 02 Apr 2023 19:15:41 +0000
Message-ID: <218455.c1493418760@nixpkgs.nixlore.dev>
In-Reply-To: <218455@nixpkgs.nixlore.dev>
References: <218455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218455#issuecomment-1493418760
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was inside the `.env` file:

```
LANG=en_US.UTF-8
LD_LIBRARY_PATH=/nix/store/cgmpl823df6sjgc9qbb9wrw379x8yvwk-curl-7.86.0/lib:/nix/store/3xm08j9yrcj91saxq4s3ndl2gc2n717v-libkrb5-1.20/lib:/nix/store/wprxx5zkkk13hpj6k1v6qadjylh3vq9m-gcc-11.3.0-lib/lib:/nix/store/zaflwh2nwzj1f0wngd7hqm3nvlf3yhsx-zlib-1.2.13/lib:/nix/store/wkmc51s1nyyic7ym9c44k57wk8aqlpp9-icu4c-72.1/lib:/nix/store/8mag3ysxw4ln93jpdx7k2i4ci39pzlxf-lttng-ust-2.13.1/lib:/nix/store/zpwhl35d2dkj0p4bli5wp6sw1vfsyab5-openssl-3.0.7/lib
```

And Nix crashes:

```
/nix/store/iij5d6mjlcby5al6ifjcqj2fgy0lyg9m-nix-2.13.3/bin/nix version
/nix/store/iij5d6mjlcby5al6ifjcqj2fgy0lyg9m-nix-2.13.3/bin/nix: /nix/store/wprxx5zkkk13hpj6k1v6qadjylh3vq9m-gcc-11.3.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /nix/store/iij5d6mjlcby5al6ifjcqj2fgy0lyg9m-nix-2.13.3/lib/libnixstore.so)
/nix/store/iij5d6mjlcby5al6ifjcqj2fgy0lyg9m-nix-2.13.3/bin/nix: /nix/store/wprxx5zkkk13hpj6k1v6qadjylh3vq9m-gcc-11.3.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /nix/store/iij5d6mjlcby5al6ifjcqj2fgy0lyg9m-nix-2.13.3/lib/libnixutil.so)
/nix/store/iij5d6mjlcby5al6ifjcqj2fgy0lyg9m-nix-2.13.3/bin/nix: /nix/store/wprxx5zkkk13hpj6k1v6qadjylh3vq9m-gcc-11.3.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /nix/store/xjbyll8g4xb2kjz728r3sa5ygnff4x39-aws-sdk-cpp-1.9.294/lib/libaws-cpp-sdk-transfer.so)
/nix/store/iij5d6mjlcby5al6ifjcqj2fgy0lyg9m-nix-2.13.3/bin/nix: /nix/store/wprxx5zkkk13hpj6k1v6qadjylh3vq9m-gcc-11.3.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /nix/store/xjbyll8g4xb2kjz728r3sa5ygnff4x39-aws-sdk-cpp-1.9.294/lib/libaws-cpp-sdk-core.so)
```
