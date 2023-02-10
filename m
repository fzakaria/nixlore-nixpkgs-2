From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envoy: build with noexecstack
Date: Fri, 10 Feb 2023 10:43:27 +0000
Message-ID: <215501.r1292905131@nixpkgs.nixlore.dev>
In-Reply-To: <215501@nixpkgs.nixlore.dev>
References: <215501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215501#pullrequestreview-1292905131
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The upstream Envoy builds in fact do not have an executable stack:

```bash
#!/usr/bin/env nix-shell
#!nix-shell -i bash -p curl prelink
curl -L -O 'https://github.com/envoyproxy/envoy/releases/download/v1.23.3/envoy-1.23.3-linux-x86_64'
execstack -q ./envoy-1.23.3-linux-x86_64
```
```console
- ./envoy-1.23.3-linux-x86_64
```

At the same time, the latest envoy from `nixpkgs` has an executable stack:

```console
# execstack -q "$(nix-build -A envoy)/bin/envoy"
X /nix/store/36l6dkvnkzs1rjng6ib7jsvy8lllk9gl-envoy-1.23.3/bin/envoy
```

With this PR, the resulting `envoy` binary also no longer has an executable stack 🎉:

```console
# execstack /nix/store/c5ivmpqz4yhlvlwx0d99bb8h344f9rl4-envoy-1.23.3/bin/envoy
- /nix/store/c5ivmpqz4yhlvlwx0d99bb8h344f9rl4-envoy-1.23.3/bin/envoy
```

This also allows setting [`MemoryDenyWriteExecute=`](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#MemoryDenyWriteExecute=) in the NixOS module to `true` (if `wasmr` is not needed, which requires a WX stack – note that [LuaJIT does not require an executable stack](https://github.com/LuaJIT/LuaJIT/blob/d0e88930ddde28ff662503f9f20facf34f7265aa/src/lj_mcode.c#L137-L166)).

Reviewed-by: veehaitch <veehaitch@users.noreply.github.com>
